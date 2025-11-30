class Workflow
  Event = Data.define(:method, :output)

  EVENT_LOG = [
    Event.new(method: :create_random_number, output: 42),
    Event.new(method: :append_to_file, output: :ok),
    Event.new(method: :log, output: nil)
  ]

  def self.replay(method_name)
    EVENT_LOG.find { |evt| evt.method == method_name }
  end

  def run
    rand = create_random_number
    if rand.even?
      result = append_to_file("even_numbers.txt", rand)
      log("Appended even number #{rand} to even_numbers.txt", result)
    end
  end

  private

  def create_random_number
    Workflow.replay(__method__).then do |res|
      return res.output if res

      rand(1..100)
    end
  end

  def append_to_file(filename, number)
    Workflow.replay(__method__).then do |res|
      return res.output if res

      File.open(filename, "a") { |f| f.puts(number) }
      :ok
    end
  end

  def log(message, result)
    Workflow.replay(__method__).then do |res|
      return res.output if res

      puts "#{message} - Result: #{result}"
    end
  end
end

if __FILE__ == $0
  Workflow.new.run
end

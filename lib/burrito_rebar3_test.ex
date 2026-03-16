defmodule BurritoRebar3Test do
  def start(_, _args) do
    args = Burrito.Util.Args.get_arguments()

    IO.puts("Arguments: #{inspect(args)}")
    IO.puts("Started from: #{Burrito.Util.Args.get_bin_path()}")

    IO.write("Testing jiffy JSON encode... ")
    test_jiffy()
    IO.puts("OK")

    IO.write("Testing USB device enumeration... ")

    case test_usb() do
      :ok -> IO.puts("OK")
      {:error, reason} -> IO.puts("SKIPPED (#{reason})")
    end

    IO.write("Testing local rebar3 NIF with config.script... ")

    case test_local_nif() do
      :ok -> IO.puts("OK")
      {:error, reason} -> IO.puts("SKIPPED (#{reason})")
    end

    System.halt(0)
  end

  defp test_jiffy do
    json = :jiffy.encode({[{<<"hello">>, <<"world">>}]})
    {decoded} = :jiffy.decode(json)
    [{<<"hello">>, <<"world">>}] = decoded
  end

  defp test_usb do
    {:ok, _devices} = :usb.get_device_list()
    :ok
  rescue
    UndefinedFunctionError -> {:error, "usb NIF not available"}
  end

  defp test_local_nif do
    platform = :test_nif.platform()
    arch = :test_nif.arch()
    IO.write("(platform=#{platform}, arch=#{arch}) ")
    :hello = :test_nif.echo(:hello)
    :ok
  rescue
    UndefinedFunctionError -> {:error, "test_nif NIF not available"}
  end
end

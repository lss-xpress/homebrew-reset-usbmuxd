class ResetUsbmuxd < Formula
  desc "Binary to kill usbmuxd with root privileges"
  homepage "https://github.com/lss-xpress/reset-usbmuxd"
  url "https://github.com/lss-xpress/reset-usbmuxd/archive/refs/heads/main.zip"
  version "1.0.0"
  sha256 "baac6bf310a1de030c4e1b09562a1cf9a52b6b6cd976654c81bdce126301caf4"

  def install
    system "clang", "reset_usbmuxd.c", "-o", "reset_usbmuxd"
    bin.install "reset_usbmuxd"
    # Ensure binary is owned by root and has setuid permissions
    ohai "Setting binary permissions..."
    chmod 04755, bin/"reset_usbmuxd"
    system "sudo", "chown", "root", bin/"reset_usbmuxd"
  end
end

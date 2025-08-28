class ScantailorAdvancedOsx < Formula
  desc "Homebrew formula and App bundler for Scantailor (Advanced)"
  homepage "https://github.com/LucienBrule/scantailor-advanced-osx"
  license ""
  head "https://github.com/LucienBrule/scantailor-advanced-osx.git"

  depends_on "boost"
  depends_on "qt6"
  depends_on "libtiff"
  depends_on "libpng"
  depends_on "jpeg"
  depends_on "zlib"
  depends_on "cmake" => :build

  def install
    vtag="#release@#{version} (build #{Time.now.utc.strftime("%Y%m%d")})"
    if build.head?
      vtag = "#master@#{version} (build #{Time.now.utc.strftime("%Y%m%d")})"
    end
    if File.file?("version.h.in")
      ohai "Setting versioning tag to #{vtag}"
      inreplace "version.h.in", /#define VERSION "([^"]*)"/, "#define VERSION \"\\1#{vtag}\""
    elsif File.file?("version.h")
      ohai "Setting versioning tag to #{vtag}"
      inreplace "version.h", /#define VERSION "([^"]*)"/, "#define VERSION \"\\1#{vtag}\""
    end

    inreplace "src/foundation/Proximity.h", "#include <limits>", "#include <limits>\n#include <algorithm>"
    inreplace "src/core/Utils.h", "#include <QString>", "#include <QString>\n#include <QObject>"

    mkdir "build" do
      system "cmake", "..", *std_cmake_args
      system "make"
      system "make", "install"
    end
  end
end

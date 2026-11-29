# Local preview only (GitHub's build runs an older Ruby and never loads this).
# Liquid 4.0.3, pinned by the github-pages gem, calls Object#tainted?, which
# Ruby 3.2 removed. Taint tracking is gone, so "not tainted" is the truth.
class Object
  def tainted? = false unless method_defined?(:tainted?)
end

# frozen_string_literal: true

require 'yaml'

# @summary Convert a data structure to a YAML document.
#
# Module-local replacement for `stdlib::to_yaml`, which only exists in
# puppetlabs/stdlib >= 9.0.0. Shipping our own copy lets this module work
# with older stdlib releases (e.g. 5.x) and avoids the deprecation warning
# that newer stdlib releases emit for the non-namespaced `to_yaml`.
Puppet::Functions.create_function(:'otelcol::to_yaml') do
  # @param data
  #   The data to convert to YAML.
  # @return [String] The YAML document.
  dispatch :to_yaml do
    param 'Any', :data
  end

  def to_yaml(data)
    data.to_yaml
  end
end

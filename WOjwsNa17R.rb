# Chef recipe to install a package
package 'git' do
  action :install
end

# You can customize this recipe to install other packages as needed
# For example:
# package 'nginx' do
#   action :install
# end
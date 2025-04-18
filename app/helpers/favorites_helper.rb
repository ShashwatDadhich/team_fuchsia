module FavoritesHelper
    def watch_image(watch)
        if watch.image_url.present?
          watch.image_url
        elsif watch.figure_image.attached?
          url_for(watch.figure_image)
        else
          'https://via.placeholder.com/250'
        end
      end
end

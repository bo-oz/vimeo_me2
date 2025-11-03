module VimeoMe2
  module VideoMethods
    module Thumbnail
      def thumbnails(**args)
        get('/pictures', **args)
      end

      def add_thumbnail(**args)
        post('/pictures', **args.merge(code: 201))
      end

      def get_thumbnail(thumbnail_id, **args)
        get("/pictures/#{thumbnail_id}", **args)
      end

      def edit_thumbnail(thumbnail_id, active, **args)
        patch(
          "/pictures/#{thumbnail_id}",
          **args.merge(
            body: { active: active },
          ),
        )
      end

      def delete_thumbnail(thumbnail_id, **args)
        delete("/pictures/#{thumbnail_id}", **args.merge(code: 204))
      end
    end
  end
end

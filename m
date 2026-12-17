Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526457;
	b=quP2gRL0j+P53mtSifzlgw9qz/FcJCfice+VovMRVM05JF+G9USurenFe6QKjgFSqakF
	 BeaZytvZBubVe4mUagQsuqMXIlRN4MPzG1mp1pMe0f/1sqSBeyBayKAYyJFYUspt8wCQb
	 d9JgCNVyD5o9yu4JkcmxTLMLpKRuD1WnvePgaJGlix1S74dBO+Zy3KgwvEfQZiwA1f+/S
	 dF8SJ2cm6Rx6AOiUnODs1i8ezDk0B5JBOtpUU6M6WDTVISh+QvCBX4Rs/MTft74tdOn+u
	 rsBWuWc86netc2iI60I5eOwJiQOHt/S6fW0JiuN81vOLkjyV1uPgao8dhSK0k1YCL5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526457;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N7QpULzlKo1vu8ya1iAeQN+xjp0mZ8HYYI5dkVLxCNA=;
	b=Qt6dK4d3uCwZ3C5VciNZDjD93zhndz1ogrKmLFYPAoXDu/Gz6LzeWIVDdUwXNIQXA5iB
	 IDyxBDyV9yOrbpoc3o3o02/ODf+JCrLfML2Cu0IIvN/7pE0sJalfPgsuimQ4lko6ZTA2c
	 pgO3RJ4SYcVIEyItUiGj9a+jXw0bTIXm96iJz6JA6104wntKbFM47aYP1+s5+uIwD3hWg
	 iFBOVNupUjEQv3i9TX8f6dr08zNS7MlfhfrcNJEzBDq0WzDEx+rzqND2IjkeDxo/l+qQ0
	 ISeRQCd1Ju6qoFpO9yBaR7pMLUTduBudJkHP3iNBVbQJmz4SLfCEkSFV2QeenBcBy/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B772B606A333;
	Thu, 17 Dec 2026 16:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B772B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 6275FC9341; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Jay Vosburgh <jv@jvosburgh.net>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v14 04/15] virtio_net: parse tunnel csum_start little-endian
Date: Fri, 18 Dec 2026 01:54:04 +0900
Message-ID: <20261217165415.20980-5-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165415.20980-1-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: "Michael S. Tsirkin" <mst@redhat.com>

All tunnel related virtio features are > 32, so none of this
functionality can be enabled on legacy mixed-endian device.

Accordingly, all tunnel header fields, csum_start included, are
little-endian.

The nested virtio net header import parses csum_start that way, but the
inner transport offset is parsed with the endianness specified by the
interface.

If tun is misconfigured to legacy big-endian mode while the tunnel
features are enabled, the two parses of this field disagree, and the
value stored in skb->inner_transport_header - which is only
bounds-checked from below - can point past the end of the packet, where
GSO segmentation later dereferences it.

To fix, parse the field little-endian in both places.

Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
Cc: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 include/linux/virtio_net.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index fc9667176f23..3135dae031a4 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 	inner_l3min = virtio_l3min(inner_isv6);
 	outer_l3min = ETH_HLEN + virtio_l3min(outer_isv6);
 
-	inner_th = __virtio16_to_cpu(little_endian, hdr->csum_start);
+	inner_th = __virtio16_to_cpu(true, hdr->csum_start);
 	inner_nh = le16_to_cpu(vhdr->inner_nh_offset);
 	outer_th = le16_to_cpu(vhdr->outer_th_offset);
 	if (outer_th < outer_l3min ||
-- 
2.54.0 (Apple Git-157)


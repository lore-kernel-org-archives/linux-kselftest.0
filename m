Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891959;
	b=S0dcS2HU/Wqc57g1lkhh5ZVGb3L2fYFta8c9FYgckr67bNfHXIP0xamHIZlmuPfyEUVi
	 glNZurccN1p4ErZZ/HD+FGYVHcXMZZkZlhCPIQD1Q+wZDa2pRChMcO/h7MZCZyJspZoOm
	 i+ZBqyg33egrXuzKGq/iHVpbFiRAvtTGyHLZqwPntZ4aMUMc8M7t5uDm/2Z2Dwh31YiJr
	 kyIOQTr1P8ZaAEJ8uZKmS+HbzCqwGJmbZ6b9kqjR57RZ640rO7hgnaF2iRiTlwPwbH9K+
	 aHJA1sR+L5Be2sYYV7u8j2n1CVmd8yGmLF5F7fPg8y2kE6P5Jizkb0QeqGxSn9uww8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K4Id01+l1ANl4NorSDlKYaiE+9Bc+VtlGu0rmQUqgQM=;
	b=L2kTqWNfBLxZ5ZNg8rxvEyM/d7FHB4nBSm55UE6frOL9BtB4sk3r4wcPSnzmqOyVcoQy
	 RwYEItjpe7mSz7R4OPzFT0/Hav+m+4aJbiUvnvzUsWHEOBcNvgPCTh1aQ1EFRQEroih+n
	 CmlotrEK8OuFgHgPRQwJsv4HFwoX6v07c922jGHQsJusZPqh9iC00jD66WUvMMev6JUa/
	 cZ3iU4daxfp9tfaNaNhhV9PYLqGjYBC1BZLzKbKN+tjmOtVaTTbX8pTcuud7yarcKPxOH
	 kVztMFlA0eQ/mZNzLz4y2kWiC40/6iYIipvrvVaSgdfc3ogmcb7OabYRmL7Ckf+7dWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZnp2TJU;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94647606A334
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 22:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94647606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZnp2TJU
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab327ff1bso124105eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 14:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891958; x=1798496758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K4Id01+l1ANl4NorSDlKYaiE+9Bc+VtlGu0rmQUqgQM=;
        b=iZnp2TJUxzJGGd4lenwh+g4l/UMLW3siHpV0m3NvnJCQXCsar57tAthf10uBx3Bg7M
         hI0rSLgQf8GZPFoNS9DfOvK81gzDA2/VfsY6d68ukrsrwIiGqP/Yv/5p7Gdx1tFJ8b/H
         yAicaDuUFtIhuFXJhUN1Ad3vt5pYLFzPN6+bKLy22EeMLpn7g+Uy+fjXE7Udzs427tW5
         c/bWUkULjlYRtEzMxnjRm5+zYDE7bVE3C20CVvoLiu3Q5YJYccjqHo042oykj+sBpnZy
         ZoMdbBsg4jM+VqTjRGfOrET4Zx5iLnRVmc8rQqjetwGxNYtNU1v9qTRdGV2jiyv+MLAq
         m7lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891958; x=1798496758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K4Id01+l1ANl4NorSDlKYaiE+9Bc+VtlGu0rmQUqgQM=;
        b=PDdMs8X7+BNBbLfH8GOgF8UZ9L9awLfeH4gKVQdN28t/c405u0nEEEEZ/4QKmT/vB5
         srRUcHfrvTWpi1qz4dVMao2Qqt3yWmtSKvS5iveQLn5bMDF2MubUYifVLIczoxSElOnD
         MfHuLgtLC5nz9q6yyedY+mSrt65FzwwpXT8qWnT+0MPph/5QoQiYnvtnXp0TXbWgOPZT
         10OvDMrLmK5QC2sxLMDRDKI71aXJUSteCmxdTmU8HL+mP2ZxXdPSaskGcsfqb9m/CYbF
         r2naqyHio0bYl5jCybFdrvG87HNawnY1aVxYftLUEb1PoMrhfAZmjrV67Nb6KFcLODQ4
         1LIA==
X-Forwarded-Encrypted: i=1; AL+hErHcW+lXvqz2ybM8s6S7SY9tVn3szdLNxZqp2qN4eRA9ftixaSCpQlSw+fWMlpEb+UdssruppYfUiozMQXX+k2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqTLGqDEqxRpoSPcGFizo8CDzD2orr+Q1oEEOIMBFkJDvt/9OT
	Gr7D3oLGn++8pn/42tFccQ+YiSHT6PY2iQ7WXKG8Z54rO1/SAo6ivxEc
X-Gm-Gg: AZFdTZfgELdfLeOZlvzCXywOFvcgPdFYwDjyUjnMAwEtsqH+MwJZysmNkN1ZUgI31ZI
	ouaQiuH/VQBXmGtiRDiFh8gLuPUNoXg0Px+RNSn/FnljzDVWiV2Su0oRXC4MOUc6b/GMPXOP4uD
	umESrNKQhUWcijYlUqQ9AaYoR8WgAooRBdedg8gPdXMzXwSYZA3Jk386Cy6olLGCDGsmp203K3j
	1BiL9WdjlxHfNCoXXwlgnAWPLAO6ytIdkMgMY8k/xePYdjV6drIr5VeGZvkiYqHmRxQgEv8/9fn
	DtxlC6YeyGw5k13eMfJ6zY1fNj/iZggmAXl+tDYQfj2WOKcfGwXOMlky9lcOfnosNCZV9eXoadG
	Wr5r/IiMmMMqomnIUe0ruKyuKfiaZuYiCnKaY89+ZGkgDRI7awkFrAgyxScUxSQJrrfjLgjPhG4
	Jg+fD1+cQ/yQ1QuBAWagUTLbC7/Pn9XFm58oalWJy+jzNgwyqdunf/M82Px9e3E5zRkHXY2VB9V
	aByyufIQ9QdCHs570P/Z+0Z8UhirTHpmQIDlYHap41x94icWuqAkVUn8WmCxkMwmn/+xE208T8E
	2WrTSXLr4FzyaY5CyItTUix2R0ZXFZ0ye87cp/HDley1adqIXRthkE6Rx7dz+wmPHtBbwDfCSDK
	IxLLcOS83jgyXwbSFJcdClKpz26W9KLZG8Gsozfyy17kxwdEu5fHhGC8LU4KTFVdL7g==
X-Received: by 2002:a05:7300:c8a:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38ad48808d7mr2261803eec.15.1797891957593;
        Mon, 21 Dec 2026 14:25:57 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:54e1:5940:431c:d33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm29120516eec.13.2026.12.21.14.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:25:57 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Petr Machata <petrm@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	magomedov.murat@gmail.com
Subject: [RFC PATCH net-next 1/2] vxlan: use the device VNI for an FDB entry added with a source VNI
Date: Mon, 21 Dec 2026 14:25:53 -0800
Message-ID: <20261221222554.1077961-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261221222554.1077961-1-dave.seddon.ca@gmail.com>
References: <20261221222554.1077961-1-dave.seddon.ca@gmail.com>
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

On a VXLAN device without "external", vxlan_find_mac_rcu() looks up
an FDB entry by MAC address and device VNI. vxlan_fdb_alloc() stores
the source VNI from the request. If the two VNIs differ, the add
succeeds but the lookup misses the entry.

I found this while testing bridge commands with nlcapgen. I reproduced
it with bridge 7.2.0 on unmodified net-next at 73726e7bf8e6.

  # ip link add vx0 type vxlan id 100 dstport 4789 nolearning
  # mac=02:00:00:00:0b:01
  # bridge fdb add $mac dev vx0 self dst 192.0.2.1 src_vni 300
  # bridge fdb get $mac dev vx0 self
  Error: Fdb entry not found.
  # bridge fdb add $mac dev vx0 self dst 192.0.2.2
  # bridge fdb show dev vx0 | grep "$mac"
  02:00:00:00:0b:01 dst 192.0.2.2 self permanent
  02:00:00:00:0b:01 dst 192.0.2.1 self permanent
  # bridge fdb del $mac dev vx0 self
  # bridge fdb show dev vx0 | grep "$mac"
  02:00:00:00:0b:01 dst 192.0.2.1 self permanent

Transmit uses the same lookup. With the first entry in place, I sent
three pings to an address behind that MAC. The device dropped all
three. With a default all-zero entry to 192.0.2.2 as well, the three
frames went to 192.0.2.2 and not to 192.0.2.1.

Commit 3ad7a4b141eb ("vxlan: support fdb and learning in
COLLECT_METADATA mode") added NDA_SRC_VNI to distinguish entries for
the same MAC on different VNIs. For FDB adds, bridge(8) says src_vni
is used only in external mode.

Before commit 1f763fa808e9 ("vxlan: Convert FDB table to rhashtable"),
lookup without "external" used the MAC alone. On the parent of that
commit, get found the entry, the second add failed with EEXIST and
the delete left no entry. I reproduced the problem at that commit.

Use the device VNI in vxlan_fdb_parse() on devices without "external".
This gives insertion and lookup the same key and keeps accepting
requests that worked before the conversion. Keep the length check for
NDA_SRC_VNI. Leave external mode and the remote VNI unchanged.

A flush by source VNI compares the stored value directly. Even before
the conversion, a flush with src_vni 300 removed the first entry.
With this change, src_vni 100 removes it and src_vni 300 leaves it
in place. An unfiltered flush still removes it.

I also tested a dynamic entry with an all-zero MAC and src_vni 300.
Bringing the device down removed the entry both before the rhashtable
conversion and on unpatched net-next. With this change the entry stays in
the FDB because vxlan_fdb_is_default_entry() now matches it.

Switchdev notifications now carry the device VNI. This can affect
the VNI check in mlxsw and which entries are replayed to the driver.
I did not test switchdev hardware.

I ran the commands above and the pings in QEMU with KASAN and
lockdep. With this change, get finds the entry, the second add fails
with EEXIST, the delete leaves no entry and the three pings are
answered through 192.0.2.1. The new selftest failed without this
change and passed with it. An earlier run on net at 3a45af2378af, with
two cabled ConnectX-4 Lx ports (mlx5) carrying the VXLAN packets, gave
the same results.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 drivers/net/vxlan/vxlan_core.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index 33a5fabfe7bf..cbabc1c8e4d0 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -1215,10 +1215,13 @@ static int vxlan_fdb_parse(struct nlattr *tb[], struct vxlan_dev *vxlan,
 			NL_SET_ERR_MSG(extack, "Invalid src vni");
 			return -EINVAL;
 		}
+	}
+
+	/* Without collect metadata the FDB is keyed on the device's VNI */
+	if (tb[NDA_SRC_VNI] && (cfg->flags & VXLAN_F_COLLECT_METADATA))
 		*src_vni = cpu_to_be32(nla_get_u32(tb[NDA_SRC_VNI]));
-	} else {
+	else
 		*src_vni = cfg->vni;
-	}
 
 	if (tb[NDA_IFINDEX]) {
 		struct net_device *tdev;
-- 
2.56.0


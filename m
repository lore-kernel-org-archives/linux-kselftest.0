Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797173222;
	b=aC+D/Bh0Vm39dO+PusieRS8G/VMdjtktFR/wKlFOALEqY/AuZ54/BRnqBvvK57l9rHxP
	 6UOcoUQsNfcVyD7s47JyXfd4BOCsM8HygDxr1Ga2WCq+EPwHtdiKQRm8FWMxW54eSrjBi
	 ycv9UjpBmPif5XOMPpG0QmXtDTvlDKoKUYXulp7fAhYyRe7q0O3oYqSZsKjMp5bJYoEs1
	 U4VRylVn4MdmmiUdelKzo7q8r3T+MZkXpsi42VPoAPE7BBg52BzujDSU3YdHrVpRuwqf2
	 DnzoZv0I/VQmYO3ci/detFvLDXRq1vJO0Z/Szpw8ukpZA6svCrBPMLct8Al4Gbng7Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173222;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vEnxwGH7gXfLcsgMzt1yXtGfLECx738lpGh7sLoPfAw=;
	b=SjAL5IZR921iWmVmDW1DF5UlzYvo1RW/jFdv81gXKRao2tlF3n5iKS4V12u91XPxduKg
	 b6+0DAqvxudiF+9w8sY0Qwp97YcB7fxCjnegVX0gRItJCBKQ1LxksrfIxY13Qsly7+7mS
	 rtqsP1dBqXdea3zwOniZCp3P5NMQJ19vh5TeZyCIV8V0Ufya5Kfz6oC3AbPSGYu0u1QLo
	 /qPHTAg3lGT4K0eD0gDeNwE/4LrTx6NFP6qdix2L1r8I21OgjGOAdJKJT8mdcB3SMpyAA
	 pOxP2WW4VNwzxRfzO9iWUSgcayDQd8ZTNziEcIkkpQTtMnjeEokrcSxgch3HcZs2K8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buSqcxp0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835E7606A331;
	Sun, 13 Dec 2026 14:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buSqcxp0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797173222;
	b=vKSjbuxq7lE/iSv5yPrx8B1t1nGZVwB17qwxybLnGHnvDFNFiazqhh4sA+ey4hR/kmby
	 hVxKM9dfKFAmTk/tc0DtT6yCmp0VfScyfJXWHfvaQfJLwwp1DvkBf5IN+VrmE9+2cgAnx
	 sHQ6M1kwzzqDV39GEGlsfauUtSAioogOl4QgHjWOUBbWEzlixcUDfLWWTbT+7M2hOHlHp
	 7xByoE+qhFbqN7/EYJ5OauDnC4FAPUle8Pt1ihiYakq2ROImd69Th8DM5PMalQnFdv3b+
	 JsfOzGG9mhY7HMspWpCCwFmKWkELYyCrxQJ8Z9Zh1RoSWnWbRXlqKG2JpI3x8GYGr6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173222;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vEnxwGH7gXfLcsgMzt1yXtGfLECx738lpGh7sLoPfAw=;
	b=1CeAwAlTN4aDgvvQnbeukPBSupOEU2rCfAXrxrkS72CkVkm0Utc3v4oVJPgmaZba+Gj3
	 PTpl9zg2xU3CeAfI5nHP0tZ7RZh3Rg8H5iVdd/GukzKiK8E09MScZzYtE9V13lwWSCKSb
	 390n14oqMmJDXnPJvwFnpfZHXgX0ftDWhQ+KVmve2Etv6XnAEtD71j5ttbmPxwZ7ci+fM
	 ls+BReau/Y06NiqGIJfEmg4hCZ69EyPOjuz1R9hzC4xcGQXafM+K3qqxYSVFBXkqG3V6g
	 a+sUcHlg0VAhsE2Dm/oxCdHjndFjhANg+/fO1J7OvLD+UQB3Ia0TgipWPcX4AS9iI7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 75C491F01563;
	Sun, 13 Dec 2026 14:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173222;
	bh=vEnxwGH7gXfLcsgMzt1yXtGfLECx738lpGh7sLoPfAw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=buSqcxp0UsKY3e6XEN6GiHzAH85KRtVCkhS7pAlX26geUykiwHLaanZtbsY7jU0HR
	 V5VLzAXFYawTAz4Ta9b639aTj4LKVhyt5BtndMogSSffBGq74wFhhVTzKjWLteVFyr
	 Xci/IaeeeMLDY/fMsb7i877TfqMDTSxjzXsZOrSfm3bvPkUj3raqZs/7nGFjsUoQqI
	 wyjImzqGBUr7fB30xp3HUldAi+pZyHwpfGGTT2YwchgEyswIG8708F6pzKm3kznXRz
	 BCLNk0j0rphaDvnYv8K4BWErxfElDB9Heh+sBe0TGZfuDfkP+KPbuqQwpabfA0rfst
	 A2sL3YTZmyoqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0297E53509;
	Sun, 13 Dec 2026 14:47:01 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Sun, 13 Dec 2026 15:46:51 +0100
Subject: [PATCH net-next v5 2/5] netlink: specs: rt-link: add the lisp link
 type
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-for-upstream-lisp-v1-v5-2-901b187a1d18@free.fr>
References: <20261213-for-upstream-lisp-v1-v5-0-901b187a1d18@free.fr>
In-Reply-To: <20261213-for-upstream-lisp-v1-v5-0-901b187a1d18@free.fr>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vincent Jardin <vjardin@free.fr>, Donald Hunter <donald.hunter@gmail.com>, 
 Nicolas Dichtel <nicolas.dichtel@6wind.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 =?utf-8?q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>, 
 Danielle Ratson <danieller@nvidia.com>, 
 Willem de Bruijn <willemb@google.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797173219; l=2268;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=x6aOKAOMNECUp6NvsQyAPJGnLyjzcdR34ykF4C694IA=;
 b=+5sRWGC44Dn0LSHTN6T9rQJKLEusSW4dwCvwKGmyEl0CORXA4heEnXOR7n8UoKYPvjYHbi6G+
 TgB1SNv3Ba1CN2PgQ7o7eW/lzn5k2sx68AqEazxrPvBogBGSINjcSR3
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr
Content-Transfer-Encoding: 7bit

From: Vincent Jardin <vjardin@free.fr>

Describe the attributes of the LISP devices.

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
 Documentation/netlink/specs/rt-link.yaml | 43 ++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/Documentation/netlink/specs/rt-link.yaml b/Documentation/netlink/specs/rt-link.yaml
index 81b58633911d..e525489f2dd0 100644
--- a/Documentation/netlink/specs/rt-link.yaml
+++ b/Documentation/netlink/specs/rt-link.yaml
@@ -2360,6 +2360,46 @@ attribute-sets:
         name: pairing
         type: u32
         enum: netkit-pairing
+  -
+    name: linkinfo-lisp-attrs
+    name-prefix: ifla-lisp-
+    attributes:
+      -
+        name: id
+        type: u32
+        checks:
+          max: 16777215
+        doc: |
+          Instance ID of the packets that the device sends and receives,
+          24 bits. Either this attribute or collect-metadata is required,
+          not both.
+      -
+        name: collect-metadata
+        type: flag
+        doc: |
+          The device takes the instance ID of the packets that it sends
+          from their tunnel metadata. It receives the instance IDs that
+          have no device, and provides the instance ID as tunnel metadata.
+          Either this attribute or id is required, not both.
+      -
+        name: local
+        type: u32
+        byte-order: big-endian
+        display-hint: ipv4
+        doc: |
+          Source address of the packets sent to an IPv4 RLOC, when the
+          tunnel metadata do not give it. A unicast address of global
+          scope.
+      -
+        name: local6
+        type: binary
+        display-hint: ipv6
+        checks:
+          exact-len: 16
+        doc: |
+          Source address of the packets sent to an IPv6 RLOC, when the
+          tunnel metadata do not give it. A unicast address of global
+          scope.
   -
     name: linkinfo-ovpn-attrs
     name-prefix: ifla-ovpn-
@@ -2424,6 +2464,9 @@ sub-messages:
       -
         value: netkit
         attribute-set: linkinfo-netkit-attrs
+      -
+        value: lisp
+        attribute-set: linkinfo-lisp-attrs
       -
         value: ovpn
         attribute-set: linkinfo-ovpn-attrs

-- 
2.43.0



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797806522;
	b=dmzgq4BEuwhAaIZEWVtCckqGvmatXx9SRkMyJRO1fmRPBT90GkDWyZTjILV2CObPSfm8
	 Oj/mEcPXF/5NMYc3Rfa0PAcgPe10IzAxeKN12IKr/I0a6MQF8G1NLMEaE7AeQsmqz66QG
	 60T2v1dRs0ZohIvXnWsDjC90ltbUrOXClFMnAvJv55mn4TVYKTM/f1TZCXYM0w86B45Op
	 qTCX9Q4ie9m/7dMjkU1TNIw5o9I3AM/b4bRuBMmEqk3vdxapf7dFrDSlyXJY3oeUHlQj/
	 EdwPmUgnM2E9SSfpEqnPCJ+g6Ue2Jz0cjADfXpu20q8Yt9xjXl/peuiw4+wNir+WCjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806522;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vEnxwGH7gXfLcsgMzt1yXtGfLECx738lpGh7sLoPfAw=;
	b=pNm9+JATkqfhFdhoj/Uj8YhH+uyb3JmDwPlVOXkQtCjCYIUoa1iedjPipbSVjPHRQTxY
	 6e7INz8n0+GJTT7X0Pp3JBxl0cWdVJUk0Y1xRuwDYiW9x7AtUNc2ThoaDBzXO8ttPOe6+
	 L30TUDcV9RaGzRca0cx3IBfNC+i5jsb3Tlwqg4AAOnU2VCqCdd8yPJ+gSb5e/iqVtnpsN
	 XxZEO0WKCcdqghD71nZFg2NxHdClAmxy5eJATQ/wzYqgIQJ9eM45Ua8Zdd45EjtVY9IkD
	 GQeMwIAWaxrjuqerQ8Mj4dEaYajQttFZJCTgEUH6BJnpT/CkH0DhW0RN+Y59GRRNH/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaSSjFQI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8DD606A6AC;
	Sun, 20 Dec 2026 22:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaSSjFQI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797806522;
	b=rC6yJsaz5iM2amiy1gkct7ePht5i1EjxlbuCstzUA7GeAzK+6OiTaQ2vip5yQZFFSckb
	 pzzm2rq7gRs76wbrc7aRD8Q2VKfPURX6w/ue6zw4ECws5m2a9QrlYSrsJJu9PAw1Ve4Ms
	 yAjycgHR4BUxTId3ujNDrj6emG7/xj5cr/zxUWotlydo5TCqbQ9pxOOnCsB1IjrPXxfok
	 mbD8IZCmb3AdtvUl8aXsKK84nMvxY+PUVJpbOCQZ3d33slQNE5HnzOeEO1Ya6s29+o35r
	 MiEtCUVBW4DvqtYFPyZmkdeQISwbXN57uw6dQtl5RNd7U8v0fWoDkLbikLUdwtgMiNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797806522;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vEnxwGH7gXfLcsgMzt1yXtGfLECx738lpGh7sLoPfAw=;
	b=jE6NoYU8oeJl68FKIgwYN1032zO8A2HeHoe9rTGfH0kEp/GKaJxnRyDp2vAOuER1IN9u
	 v8FODn9gb+hU6kv4I/bC2XHcNEkDVlDOd1EZ3NYnUCCKCan0D/7slKjT2nBQqlNL5CiMx
	 rkAMI2FzsBhLVJuGic/xNmVpVQmlH5t38dHM4ooCGAO8oZKxyxuTw4s7e/BuNfgr9RxOu
	 Cw41A/0ZNBPd3USC/W0wdMJf5BW2Tp3OrJ+SDq/hlR5Wz0CaTXzCZSL9uMR7F49zo8L/v
	 BTOYdg2XZWUztVltgn+pAMEs6EkHz8SG8nZNKusEBSumKtVvhLvnFYjqJnUTAmtudzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48F3B1F000DB;
	Sun, 20 Dec 2026 22:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797806522;
	bh=vEnxwGH7gXfLcsgMzt1yXtGfLECx738lpGh7sLoPfAw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TaSSjFQIGBSz/OZ9LikIUEJnaA6YOIbwdVXn7Y2ITGjn5V6DJraVm2Tm4xFwDLata
	 DFs5PUDQEIncp1h/4My8ZZMOgDkA8iR0mFaN3W6mSL8YKXVbPxmT4m/WU9AgZ7JBuQ
	 i4MhOdhCB70haNTX/3iGnOWvhRM3nXPCwbPiR6xbpfJ8C1I+/wWvRpi10P50GcM/0B
	 MXmzJXHpj7M+JJlP7yP0w+JWlMJTGQXsG3/qxeZMgvpjMsOaP6ZT/d8cdsU5P6a17B
	 CRZh8EfBRq1JGdLcJCQ4QTZswMyaD5Z8mZ2sJxBx+6LJI+2W/kWdVMrhVzPycTxL6D
	 f51XQqQnuViHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA8B855E0A;
	Sun, 20 Dec 2026 22:42:00 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Sun, 20 Dec 2026 23:41:54 +0100
Subject: [PATCH RFC v7 2/5] netlink: specs: rt-link: add the lisp link type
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
Message-Id: <20261220-for-upstream-lisp-v1-v7-2-5a9c59f1870e@free.fr>
References: <20261220-for-upstream-lisp-v1-v7-0-5a9c59f1870e@free.fr>
In-Reply-To: <20261220-for-upstream-lisp-v1-v7-0-5a9c59f1870e@free.fr>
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
 Stephen Hemminger <stephen@networkplumber.org>, 
 Willem de Bruijn <willemb@google.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797806519; l=2268;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=x6aOKAOMNECUp6NvsQyAPJGnLyjzcdR34ykF4C694IA=;
 b=UNAjyCGGldP6EsE1P3A4hw1KnIWUWvpzBWyYc0WwFSEkAA0yYonuJXFmfUV3ozwGHmtDw86Sa
 tqvkO4DeTFUBEHSPohRCzxgcBZcA8yYYitFH8KQ76mtxOXmbOa8MX6S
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



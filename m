Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221011;
	b=gpV5A7YKai6BVsonW3NzL6nj+QG/C9Jq03ZTpoQPp+Q/OMfiatrgqB6lX+HiGS3y2nNS
	 fJCM3o7ZRHwNGciRvZJRKJaqmhE4dNtQf0RxEnAEa1zaNk8d/JjRTzzhHj4vsiy+CiC4b
	 81tks3ZJbRMmHzeFOflP6U6W3OikzBMXksFG76cGaNNrEP6AURlvurKIXphwT9oNovXFK
	 0Sr2GVzUPxcOr5TZj4A489dTC2V/YyTpPE7FHo0JN54IkIYKmfAJPHOHkWM0Ig2F2sbHp
	 7HYXEMCedpEfQUB4k4Sk/Dijk2V5sJiBBCj+0JrmDt+0zSfmEuzpiu5r2BLhV+iNqbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221011;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CFYkygESBaNj8VwY70ceW1BB/mN54msooa3GXd+rmPY=;
	b=xQeuMHf/HSQathFR9jc96I2kJiuimy8n6xkBWzZP2cCSKRTvUHL7PhVpyzWFQqwdmdnZ
	 uzukEfmP2ggXQ3a86f8aA4hLbk3BoLfsddgNzxFCpjM4MqtlNtzgNGAIQtI1bxj1CMfyT
	 +F2NZ4r+GON+W8PqQHJaoQ1ggyMfwYhzqW9TJqmRiI2HYYdMkyWNl0J7uhk43vbLGg+ge
	 Fee4bAJcLj6T8AzrqSA5v1yGq5++i9j/Hyzl+mUeDElDDiz70pFsNzf7lp+LLz/x8FoCJ
	 XYMItyRF6MdYakHEVrih6WMbW00WfMBYROY01cltXILyhAJMN7PpqOCLxeKWCtB/UNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0NKX7UO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3B3606A686;
	Wed,  2 Dec 2026 14:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0NKX7UO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796221011;
	b=Lf5elTDM5FwWB8zMMzOIQZe+BLjMFbca9w0C0LGIaSKvpQLUXiyt8Fw7+tobsmBIZMXG
	 6Yj1l1N3JilBNARptVnHf46QSE+l3f9RgQ9iBb1Zyx1Nw8C6/W6Q8Uzw3kEOiWf2eJls2
	 IbaDacx7sX8+vyTfo2wLHAN9PH4X+s6QsfliHcwh5F45i9oH8Cl3vgQl5PHOM+9kN8NsA
	 xGJAeilsmAPjFpa4NCJVc1I+dygHMMY73MOMQKSmncdBL8AKODJzDsQiS181uMauxIALz
	 FZi6DF3oNNwiYqiFRrDf4iAYH4nIPBCn7p3G93NYkUml/100fO0CrSZiFSC4GRYEJ8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796221011;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CFYkygESBaNj8VwY70ceW1BB/mN54msooa3GXd+rmPY=;
	b=mSvjFRQjbtE+oPK3S4j5ibC8db3+rjtMELKJIiALqKR/UnbHzOxg39t+mRJYRyzxiFqn
	 kMUYmDm3xT0YkJQV56el+lm7rhNpq6IZstPLGeyN6YpAWJKAaqzqa6bjeFgHa+thfFqFD
	 R/gJClTo1K68FJGczIL+opjmP7/z9J9fHEzWtBuMrj3q/Hx5s9n9pMzmM4yygLlV0F0kY
	 eXdJ/AqeLzPRoOemtUjyxqS6AYtmwP6/o79nyIOIyBNHmFxfCnyUY3B33uYNQJx7EGM/G
	 tkJhryPMMW+ofDi56100dxzACOl2fZ66/7OlmJWgEVTTnoNuzzdV3pVpJLjwnNDs5oQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF2FB1F0089F;
	Wed,  2 Dec 2026 14:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221011;
	bh=CFYkygESBaNj8VwY70ceW1BB/mN54msooa3GXd+rmPY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c0NKX7UOIU4IVZpgWjT7B+ttR3JHDIEG1EzRy3zaqKMQtVL7KNvtksOgj/yak5OBX
	 kwyOpD/LWhWLtmsTFgAM73idguTD8duy+ZKXoSX0ndXh6YKJkh+tXyjCAb39xYPaYg
	 1hT6blB5vjnvSur34VA0JykjsEwXF1vyWBRudm2R2MaVHACvoyhigYqGSkLRMtIlee
	 8JX7g5Lo9q5pbXI0lx/Hye12UWghXMrV0snmAvEgSzLJb4Lbj6iyLbzIwc28mHqvwE
	 cJrDjUNvEsrNNZHsCbcHRY0GXGF5cSDZU3SHmm9xWUUL4Z78JSiOvtVCl5SgJYqmPs
	 DnZvZU9IOzydw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A9C34F463;
	Wed,  2 Dec 2026 14:16:38 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Wed, 02 Dec 2026 15:16:33 +0100
Subject: [PATCH net-next v3 2/5] netlink: specs: rt-link: add the lisp link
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
Message-Id: <20261202-for-upstream-lisp-v1-v3-2-5106ead913fd@free.fr>
References: <20261202-for-upstream-lisp-v1-v3-0-5106ead913fd@free.fr>
In-Reply-To: <20261202-for-upstream-lisp-v1-v3-0-5106ead913fd@free.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796220996; l=2099;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=SDDsxd8z8UySBzOTD9/YyhVjXC5S+nLVL1HlWM+q0xI=;
 b=qjFie0DRWbGhHJV8fAMVWOQcPxkj0pR2w9PTvZfTyAWXFn8KLGYGalNw40O708RZt8omZan41
 BdZs72dI0ljAVzXSmzDlcAyJJR2BnpybzsgIY/4ViotDrPXfjD41VxE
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
 Documentation/netlink/specs/rt-link.yaml | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/Documentation/netlink/specs/rt-link.yaml b/Documentation/netlink/specs/rt-link.yaml
index 81b58633911d..0db51fa49543 100644
--- a/Documentation/netlink/specs/rt-link.yaml
+++ b/Documentation/netlink/specs/rt-link.yaml
@@ -2368,6 +2368,44 @@ attribute-sets:
         name: mode
         type: u8
         enum: ovpn-mode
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
+          tunnel metadata do not give it.
+      -
+        name: local6
+        type: binary
+        display-hint: ipv6
+        checks:
+          exact-len: 16
+        doc: |
+          Source address of the packets sent to an IPv6 RLOC, when the
+          tunnel metadata do not give it.
 
 sub-messages:
   -
@@ -2427,6 +2465,9 @@ sub-messages:
       -
         value: ovpn
         attribute-set: linkinfo-ovpn-attrs
+      -
+        value: lisp
+        attribute-set: linkinfo-lisp-attrs
   -
     name: linkinfo-member-data-msg
     formats:

-- 
2.43.0



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796946096;
	b=ck0hifTniFaUcEu5BtACkJgZjENb8zE2nGLQUaViSyuUy5eobgYu1Rbx8QAgqzAUEb4p
	 tiepY0Y8YXiTtjWLQFzpRO8LsmD8C3nfY3Er1JhjbOIZzcEPcjjy37oswQUpxI9U5aGPm
	 vhyjwvfbTgN2/d7NWUdmTnb5yWkGxSxP+rjjs/9cHmqgTN2q8XzMwFMZ61/jLQonTBmVm
	 KZ1a14TC+MHznWXr/BTFaaKzGni4NEHLsgYHSdllNW7dKBqV3ZAiIpOkYzxG7AZ4Zi5W1
	 5Bt4rPRGc4uKuvEOQajn0I1GZtdQiJz07bChqQtkk3QDiJxfgODtWSYiqcf2e4Enl2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946096;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NCMEZY6a0SafeKdx3wljvGFY8IWfdegmeAm+xB2YLy4=;
	b=tHHINZX5mqUNX0CDAPC1YCAPGJYmW/zCuUMg+PrzmGBMzf7LItjzqveVQTlauvWPLPS5
	 GytPBTmv+Y/zEIAHUvM99kylnzPYNh6wKzBcMFX2N2Y7X0S2vf9Cpb5bw9moaMsrmVSQf
	 dzgU3peHGyuRJtaY71MCTNDJ/FQDOHM/kP45qmXvV+7C1xo9dyw8M0DgXHGeuipzEVQQZ
	 3OvgjIaqdwjP1VrSwnvy6t8+Q8FaKAcGGAyDq/FOLHV4seta59zNiaPFT1/UyAnrMOIGM
	 aYZqXhUbn9N/nl+ehXgQ2hDcwU2eqGwa/MyQ6DTYEcHAk5KfOfWjaislkny3QElNZLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EILQ9ZWB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2429A606A336;
	Thu, 10 Dec 2026 23:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EILQ9ZWB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796946095;
	b=tWrPEpzfiK24JZVxp83ti8Zx+0Bs+1YoaqiHHQaEt9Kew1n260s4NzCeXQj1xGsW2Exu
	 eIK06VTLi/bCeFckUxVTfok/wF5BBh9tj4AZJbkFXq8KUKsH35U8O5e1sI8NJYdZgAkcM
	 eO+5KFGoOIpIrZPKAETYErXd9MEws7pDe8N9Rwk2j8zqIb3quiZaGyppr/j8NbeIKjDxv
	 flwlBEDlGphDwyEI42D1sRk0iQTDPaxro4NhFosIcV4GwcZYSftGzrDHYdztU2CfThJ7W
	 G2XxIAcKb5Dg8ErtcCbGDu9y2FRvsdENYqaAzLYdV5WGzwXNvt/zgvPOqmc8pCAJMqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796946095;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NCMEZY6a0SafeKdx3wljvGFY8IWfdegmeAm+xB2YLy4=;
	b=pRFuSgZABq72jbAdEnn3TI1ZrOAGmDaxUVs3uR3V/Bj7FlWFGwQCwUFR7F3uPQeH85WR
	 +z8O3FZI9q7pMsEflV8Z60VDK3bW1aF3UZH5FN95zrDWFKvOzRlQABhWcd4NnVa5jINnC
	 grTP+NZUeXmIZdWIRfyOhM8fKGk72BQ0vNISsbP/2L9RSmwezoxtaA5KjZ9tju9bsYaf9
	 6MUDSKZMh7K9QNqg6oJOjKQAsPOoJwx1yE705gRFU+bONJjOm45GANjl86LLvzB4ig0VJ
	 StWeu5ocXBkz9ijfEYYINmw5pKvj7JYnSsRuMFDBfJkgCAeUMJpwQV+3WDYsGG+lbSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 980831F00A10;
	Thu, 10 Dec 2026 23:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946095;
	bh=NCMEZY6a0SafeKdx3wljvGFY8IWfdegmeAm+xB2YLy4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EILQ9ZWB3h2X/8NbBuMOVWQB5pKd8ruQWcaNY20ByPleB7+lNZ8y11eeoKONeZfRE
	 0G9Dyqq+AxnGtcM8WnA99VUr+L6BOaDm4OS2q9/HV4Z+2ZcSeSS8MamIX8olUFvE3+
	 tX6ACBCu+7HKWei4Ollwc8KZIN76sZafKdvNuxWsN1Q16QyFU9dlVkDmmDwS3HWed7
	 d3pxOa6me2+6sS4pE6E7asXrGv0/hMzmh9n09KlgeDJ6SY6I3Oe6aW/2MMhdoAUQ+y
	 ngD1gT1n+mb3iEGQszV4CoXhjLU5Za0k+EGCviUXsgQujgCScIuZsmLbdDhro7uHoH
	 WHlAEATEeGJQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1E74A52381;
	Thu, 10 Dec 2026 23:41:34 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Fri, 11 Dec 2026 00:41:08 +0100
Subject: [PATCH net-next v4 2/5] netlink: specs: rt-link: add the lisp link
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
Message-Id: <20261211-for-upstream-lisp-v1-v4-2-41c75021efae@free.fr>
References: <20261211-for-upstream-lisp-v1-v4-0-41c75021efae@free.fr>
In-Reply-To: <20261211-for-upstream-lisp-v1-v4-0-41c75021efae@free.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796946092; l=2193;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=ttlhr9gCOde03wB/BV64/lb/uU4R3QmPBnKz5Ex3DHA=;
 b=IvX8w6u8um/HBrFVrwgwenXC0pQvPS4b5+fsIZ/I0aIN086kc1FEC4omDNmOOcojWzak/NY+0
 ot/BVcqzYFWCQ1sCAiurAKGZmMtrxiu0ktJylCR0HAAngVsCQeqyHFH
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
index 81b58633911d..543555bb17bd 100644
--- a/Documentation/netlink/specs/rt-link.yaml
+++ b/Documentation/netlink/specs/rt-link.yaml
@@ -2368,6 +2368,46 @@ attribute-sets:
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
 
 sub-messages:
   -
@@ -2427,6 +2467,9 @@ sub-messages:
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



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411640;
	b=HM6KkwaAkUTseCbyIRNIbs0wMkf/EV/mUTmVLiCR7HLBDL4dPwQI3XPXC3UnnPQQLdlu
	 QZDt8oKnF6IxQZ7oSosG4jToeqHmA7Q8iWQtwMuyykQWkca7BYMLg3T1ATEUnw5FSBs8Y
	 46suHDf7hmLgYJqMO8dJhk8My+ACYuqM7qZL3gPZ/f3X81QuGI4cjJiRRQ0OF4J6jCBGH
	 quyOA5a50szABrAM3lyQvZgZoEalilsE474WnBMN0fiysBUVdRHjhXlkM/N55PhvoZw6m
	 IQOj5VxqYr+7ZxeBFi6wDn3BFWWSlSijBZVKi7vVo6Y5G1FVMYZa+KaQ0i4Cfcy42hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411640;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vEnxwGH7gXfLcsgMzt1yXtGfLECx738lpGh7sLoPfAw=;
	b=ktTCXsCxivgtKIBtbQIJhh6pnFHJlv22iFDLKcjyTTZ+qfxH+x+C7/hKxn4jw9pHrGhU
	 0vUe779JGsxlfom5ZTdlpf9a2myWzdpXEOGkX0ceLLk6ZXyvayrHfgjdbFDtGCvIGfsor
	 cChC7yTfDy7NxxWh/apFqJhgyYptSk4XE6zhk0C5uhqhWAwjbGRlBcObQkqF9N801hIm/
	 fjfdBDjsdsYZkdsv/+S4lnqPWZ1Avf3KOsFO9i6urxyDNK0M8i+VeHAeRKWhMkJNfXbrd
	 RT+t0XZd8C1b/xnjNRwzp1NCj3yojHV0Y0pwcJr/qieJ/cnuxKrmOyMoXp1WjcwxwvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQfjzSNw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BF1606A32F;
	Wed, 16 Dec 2026 09:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQfjzSNw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797411640;
	b=k/QQNRgq4dfmvjqsNos/N3puLISo3F+hNqUcWcaShwTv2bKlTtXNG+gFRRwtMEY3zMAA
	 lLSFDmetQbU6VYso/KHzOfGrk9A04zZkieSAmHhJKT7aKvQNIGiCYopanPbPiGZCq+JGL
	 V8y67Qyw/IfGXbps4w08jIsK1myWepWZ2zh1XY0GmnaMBCjYiM3sGoFM9QnZ3PkR/flID
	 RZNVzxFiRAq2sTB+6LbZlH1shriU+kCHGBXiefOKFtUdqXOvQTpM2UoBex7R6TolUOMxX
	 jhHPlikDHaFhV1sp5RzUhQ3qft+JZuqw75mnM8DQ0GF++/FPwO4Yu9ok6s6jsJZmqNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797411640;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vEnxwGH7gXfLcsgMzt1yXtGfLECx738lpGh7sLoPfAw=;
	b=zGE779WV5fRLrynLFwckX95nOYAehOqnLmw4gdShWdZW9THU9a+KNB3oKJmptBeoWthI
	 z/BNaeB+voWR+HPCzMHiHQjXzO9gK6uipAH7+YjpZBRW7XYKgbvYsDOIId0MPWlgNDC5E
	 JfuqYP8zsEdrjhaCOoqzFkYODoM5GgRqD+4egTJvPWWadj1yeUGhMKITPZjWrWBgogpJq
	 BTjWp7ntc4m38Uz8wN80ZEao/d4f92qdZigo3fmGE0j1fHnfo5fFRao15BRwRtxwBXIYi
	 GuTEtN/xIk2MI2MOH1NMugIAcQBzTos7LeuLUHJ6grqMNBGcfn1YYSWROoEFb8zOzVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C7D31F01566;
	Wed, 16 Dec 2026 09:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411640;
	bh=vEnxwGH7gXfLcsgMzt1yXtGfLECx738lpGh7sLoPfAw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PQfjzSNwPnU6HFdLZETxONIE0FoueMcz33ZOcY3I1CLDBM9sUqdIdXo1tT0/xI6c+
	 Yayby2SpoYMWz2Jon9CeOvKqoOr6kmreERfeYyTI5Af6ssfALPDcBJgFbyR1QUxU9T
	 0WV24eGfk8ESk8TsivyCnYIXowPkJ4rltEuxdO/e2EjMWeccxiJtwaCYLXtQfFOOHh
	 /yuffIzaOD9z+Nc6PTWtSVwU2InAsMIYyOqf2+/g6wJlaNp6US9sGP6mOkyOu2VpH+
	 vaXC2ZhUKJFEWMZW4QUv0xI6abDO/sUBm7nTjN4K0a0qOaaiZtGfem7X5+Azsaku3/
	 zBQ2kctytrxNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F518545BD;
	Wed, 16 Dec 2026 09:00:39 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Wed, 16 Dec 2026 10:00:32 +0100
Subject: [PATCH net-next v6 2/5] netlink: specs: rt-link: add the lisp link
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
Message-Id: <20261216-for-upstream-lisp-v1-v6-2-93df2392ef17@free.fr>
References: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
In-Reply-To: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797411636; l=2268;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=x6aOKAOMNECUp6NvsQyAPJGnLyjzcdR34ykF4C694IA=;
 b=51To5NGSC7CHAyUYqb2i3FAarYncjRzKMIRXOlFl4M1YhtLPrpa2SUdrTMt8OlbzaYrJE4sld
 YJn9sHW2AuRB1MBHgIVWbQJWtqwRYqOQ7jWXWNKqTS22assWTm6xJes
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



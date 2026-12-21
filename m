Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892682;
	b=00J/bGF3Xa9N8RnHRzheRLFWqhdcHY51ACdMamWX5SoItO1RJ+5DOHCKD91UDn+wToeF
	 hJXOJaC/8VkEnpXTpH4Rbb3INWII0vzkkmzQZMVMatER/yEI4XS5RLL73mB/m8f7yCUCc
	 tCq8buaoiDO8FpSplaJBp9kQsjwOHzh1uKWxx8u6MIIsAdtDPr2k9IWxEwXjkbEzHlsPv
	 o5/KTVUDMM28kglegQqdRffLMXqJe+lmsC1DrqL0iDGhphE2UHPYVmwlE7MrTaBf+op36
	 Gnlz6xgpEVgmIlYd9tiB+AhZ9+XNevOQVHPCjdH98nHubavNWjE6m1x5Ih4rrnoucvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892682;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Q8K57UP5AvPAX/icW1cNhpjz34ixFBs0MAa2gYoItp0=;
	b=Fw05831uy2Fa6KtHcH5lOxz7MPnTGocM6eMIeZvuOHGRZ6dNXJWoDJwPfvU49lPealIq
	 QIKzAufWOEWYMbHTheUbQ+jXnvItVP5KtvN3gYYxLUYA+YO0ifmQ73QhEGGVc1MrfI1Gz
	 67v8pQ0xJApBFcJKpilL0kErjS5nGspNgjUsn7AH3RiGcYEzSbIt5PrZVW//6rzJv5dTs
	 IA4AEe8kD1PziPh5BEpw5VJ/MUsBZJYQZcULfbQqMaAMfGmlA2nWHdOhsaEsc0Qg81eHG
	 gnKsrDexgdT3nrKzr72AO04GLYnIRo3hl6P8qPR1qpzh5WiUfwEfydZeqZB/fo4bcUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/qPvUHI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656FD606A31A;
	Mon, 21 Dec 2026 22:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/qPvUHI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892682;
	b=mDUGBnAXUjPEfxRBAqIa3lada8xS1MQBPBz16+AUDzcmZ+eWEyeo01Q4ITOzcwA7iyui
	 3TeLukgOK1hAQOgrCkw+SwUD6YyiIfXKlkPmqxHGJCfuE1fNOWmHVwsuGdvrYO8fNzlGi
	 a22UqaBqDce/dlmstVMd87gH0sVUQMMwylkMbVjL13Cn4/KLzVTJO7nj1XA5yjILzul2S
	 Wq4IgB+tGQIY5JA77+cqud6riCypanC0sIrMyuPLpuQGXr9vvo5h8yyJ6H1hSUPJ9AtUQ
	 yuxtDlAV/k0A0LbFBCANW+hYUw6J+ahFZUGKgzwX43s3gv+NbVADh/YKYYT/80336KQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892682;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Q8K57UP5AvPAX/icW1cNhpjz34ixFBs0MAa2gYoItp0=;
	b=sTL6ETLEeJKqlk9DaBTAYkA3C6J/9EjlGZVBRxaEQppoJk8R2XdQ1n2jbGxCYa0quSxh
	 hh00A13JC7GWcZIv3aCYyloscY8yt613VInGL5a5ROWaZn33xAjxzAJWcIXIchYiV1tjF
	 cwMOSR8nnAhZgrmfpMWpgadG9Nr2XBPNo8p3pk2FUw123tw9HlzpB0nrLjygdxWfMFnVh
	 lUKPvlZfjiywng78bUg6LHBovXRhxE5hPx/NfLBtDZqHdmLqD9ANHaXEszPEqN/gmcws+
	 qeb40b2yziHlCEq3uwXsV4dZT3cOk1MI/0uZvCWGoP1lZBFv6IBs3NVEvdo1KqDfNsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA0911F000D9;
	Mon, 21 Dec 2026 22:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892682;
	bh=Q8K57UP5AvPAX/icW1cNhpjz34ixFBs0MAa2gYoItp0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=M/qPvUHIIh2TStlm9HOb3RuF9BgRB9NCo305d80xd6p6sr7amscDjzBJZQb16MwHD
	 RpXJ+MFETDIWPBYbLjBhMGryLprjL0/aUj71ojQgcr+44bR9NWrw09v42/pmEvGhra
	 X0rncks2NQkjfq1UYd9UHZhXbmhDE2/xQW26ciqoUbAW8Vj8NGf595hHzPSpNPETo3
	 9MdcEaLHAqxBsf7seKCcSgJomYYgXmud1ncyeguZnKpIZbtPThWwRWraodQ0Q94+ss
	 V0x55bwZfiG+NXCWKi083FteEYTjY/nYT7GPxPUPgUJaQ+R3Ubw6oHHQQvjIMKRrP0
	 +cM4y40RvMtyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42E5C564C9;
	Mon, 21 Dec 2026 22:38:01 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Subject: [PATCH RFC net-next 0/2] vxlan: send the mark as GBP in collect
 metadata mode
Date: Mon, 21 Dec 2026 23:37:53 +0100
Message-Id: <20261221-for-upstream-vxlan-gbp-src-v1-v1-0-66700760c020@free.fr>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEGqKWsC/x3MTQoCMQxA4asMWRsw8W9wK3gAt+KijukY0E5Ja
 ykMc3ery+8t3gxJTCXBsZvBpGjSKTTQqoPh6cIoqI9m4DXviZnQT4afmLKJe2OpLxdwvEdMNmA
 hdDu/6YkPW+oZ2iOaeK3//xUu59OvBckYpGa4LcsXvoYjy4AAAAA=
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Ido Schimmel <idosch@nvidia.com>, 
 Nikolay Aleksandrov <razor@blackwall.org>, 
 Matthieu Baerts <matttbe@kernel.org>, Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892680; l=2134;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=o31o7z7v4R5gPT2tM5JI6Q60rgQPtIIKQRmvmAoGWA4=;
 b=A1fkCtC+InuqFcDdHey42Nk0t0Te8nLhEuykWVZYzeR77xpfY4kWJZ6Q6sZjNFf1gFabom38G
 d+TECzkEq3GAYmGtLoXd5dENNLU3vuVS74AI4YhEUkQ9r72dQbIVQcQ
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr

Add micro segmentation using VXLAN GBP,so that the receiving VTEP can
filter properly.

Currently:

  device mode     remote and VNI from    group from
  - - - - - -     - - - - - - - - - -    - - - - - -
  classic, gbp    the device             the packet mark
  external, gbp   the route, encap ip    the VXLAN option of the route

It means that in collect metadata mode, a route is shared by every
local host that sends to its destination, and so is the group of its
VXLAN option.
Then two hosts behind the same VTEP, for instance in groups 100 and
200, that send to the same remote prefix get the same tunnel metadata.

Without this micro segmentation feature, the same goal could have been
done using:
- one routing table per group, with an ip rule per group and every
  route copied into each table with its own VXLAN option,
  so groups x routes entries
- a BPF program or Open vSwitch that rebuilds the tunnel metadata of
  each packet, which is no longer plain routing
- no group on the wire, with a policy that only the sender enforces

Patch 1: add IFLA_VXLAN_GBP_SRC: with VXLAN_GBP_SRC_MARK
Patch 2: adds a selftest

The iproute2 support of this option, "gbp_src mark", will be sent on
its own to iproute2-next. If missing, the selftest is skipped.

For Matthieu:
a branch with it and the uAPI header, for the CI:

  https://github.com/vjardin/iproute2/tree/vxlan-gbp-src-v1+uapi

---
Vincent Jardin (2):
      vxlan: add an option to send the mark as GBP in collect metadata mode
      selftests: net: test the GBP source of VXLAN devices

 drivers/net/vxlan/vxlan_core.c                    |  20 ++
 include/net/vxlan.h                               |   1 +
 include/uapi/linux/if_link.h                      |   8 +
 tools/testing/selftests/net/Makefile              |   1 +
 tools/testing/selftests/net/test_vxlan_gbp_src.sh | 257 ++++++++++++++++++++++
 5 files changed, 287 insertions(+)
---
base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
change-id: 20261221-for-upstream-vxlan-gbp-src-v1-a5f381274182

Best regards,
-- 
Vincent Jardin <vjardin@free.fr>



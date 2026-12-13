Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797193951;
	b=Y6ka0H9kOpOEAz6LAj3xmNy1gjGSXd85CbQTchQfMFy0Qc9JC1czYPn8/kU6llGpAzFU
	 Ud8tbggdKs9Er5VyIDOxj8yMQjgy0MOyakaWoGBewBZ1NDNnQ5Mx21ryiVdxlGzzbRItf
	 r77pnD8LE8SwAJ6drfXwVTJ/D0vglORt3vt5Ri7gmJinyi9BJ1Sf02jH6DhPsGfZqzGU1
	 mnRTBi7bAo+HBsEY6BM9JrdsJTbEqnV+zIxBc6/CLaEyAO6FNEMdMxem3wiazom/rNxM2
	 fDzwk307O9dnDulQCr3FUtgLQhTKkmr4ysDjRID5eaqlyJi77QWRS8KBlJZEXzyqjkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193951;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2RpUbK1FxiytTxIIOiPvFCCX+ZfwghiGZoZ+f/C/2a0=;
	b=m3L6+pG01eBNJljW6J0rmoZLNNnrcN/jBJZfO+82j/g7WIOcZG/du3zWdLRwTFj+nGCK
	 0Z3Vy2TKjup8JXu8mG3IqqjYCXVJO+FUY/zM4W1270SHG9koWRKRXqnbTB5bQI8gX9mp5
	 6UzWiMW5v41IZXCX84r1VpZyHWcKfpzbGn2KdiacdwtasogrM2XAzNaYMtjiYBV+aPlBc
	 9uz+XIBmgVUOEeelekajna5f7JvIZQIqeh+uz908HazUfIrm5M58iNpa63t/W4GMXw8e5
	 ChApj9z/7Oe7vLnwJetwsbizWxc1q471hWD1dlE8QI+tv5jSoejFoDPVcmGdVSQdTog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nn1HzeHQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A33606A31D;
	Sun, 13 Dec 2026 20:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nn1HzeHQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797193951;
	b=hDY6uje+EmKRMU3KXpuHbfMjQJ+0SoMBs7fvRO6P2XVG2YsXV5cbkILufVOcIR+eNfOn
	 jiKznolhvmWIG9r0hh1dyu5Bv/lleVNljgU5R570pZr8/Q0xnWpzp7U4vxuD4RgXLneqZ
	 0p+Ix6qRmzxLiKCfKqAvahgJxuyS1IqnxHudv1aTO0RpJRCGJxpMpp4tArmmcikz7nfFB
	 KGNAcPvMLTEBnr/wQvUeDZYTmAxEYk/J+spUA3bXCTpA8LGY9GDGyMFoZ0HaiYN6YfHc+
	 4oiRNfc10bUPkgniTTOzIGhH9RRCg3UYtfyoY0egudFa95sZ5HhZ5fnX3Lr3850ML9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797193951;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2RpUbK1FxiytTxIIOiPvFCCX+ZfwghiGZoZ+f/C/2a0=;
	b=fcW79UM4fCuvf9BWlCUClEMZMNUOVsmaMTHOvDyhzsB+sbqoWncI0FBjMwBSEBtado9C
	 16VonrqxUdoHgznrMthY8Fzb/JFCNEcKnzJwNHtFUDb9RtswI8fZ726Yy2OvTrCYoyxzW
	 nKpNDKUiC2Az4IuSasgm+Il+lOuGAdAoEJ/r4pU9gJ2zZ7etRPjwK3jA1r4GjBv6UW07I
	 4gzq9r9awJrttPuKHJb9z+LBu4+70RU7Fy8Z1FZF+9+qoWx3uZbxChFzyoyH/B74ni2nh
	 HtRGx5On2PupsJHbnf4yCBNLvPqcVvdiNFOLazo+70dn5pOpcSE23WY86+OL+H25QKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1B551F01562;
	Sun, 13 Dec 2026 20:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193951;
	bh=2RpUbK1FxiytTxIIOiPvFCCX+ZfwghiGZoZ+f/C/2a0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nn1HzeHQCQ9X0jMgHCibQcZzDvVycACAVFGZ4bBb9x0/BQ/AIrk6gvY8b3lb0Ewnn
	 +m0V8Y9kHTzEbR+7BZzBN9A3Ut/PsIWkuD3lhfNKRio84O/X/6rD1C81eD4c1//O0O
	 OHeyOn/nL7WAmzp8cjch1GWJ3fyG9p+a65vHwjP1NcPAkZ1cw2m76IuSx4bw5CZKKM
	 yXQxzrhdJA1W5gfPVbuU5pbqsweU5BNarQdZHfHsKVasoarMULWmNX6XJ2mhu3qtJk
	 aFUf0o+hNibFjRyk5ckpWPHwugtRGnQDzFCLPNMdPuoplviBGXrAuWynifgPrB/wVj
	 D/13moiGJ5mWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 088D35369B;
	Sun, 13 Dec 2026 20:32:30 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Subject: [PATCH net 0/2] udp_tunnel: do not cache a route of another netns
 in tunnel metadata
Date: Sun, 13 Dec 2026 21:32:27 +0100
Message-Id: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-0-99ce1c07e215@free.fr>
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
X-B4-Tracking: v=1; b=H4sIANsAH2sC/x2NwQrCMBAFf6Xs2UASSw7+isiSJk+7omtJ2iCU/
 rvB48Aws1NFEVS6DDsVNKny0Q7uNFCaoz5gJHcmb31w3p1Ne/KWF143VbwCvzOnmGawYtXKzRk
 7ItocJ4QxU88sBXf5/hdX6hbdjuMHhD6o0XcAAAA=
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797193949; l=1044;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=4unZIQkTPyKKMLCKAtf9SqKk7EGDeAMbcIxvO5/jxtk=;
 b=0qG5FMuPeEWWphGDsYnlUHMgvPs4gsvRkAstpuXM64g2VkmTm2QotAavuc/lmPlsGFwHkTr3k
 zQ3NLdOHeFsAyB53wBgtLwZ+vWydjeqUNneTVgrRXmAlTMO7TDbNttu
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr

A UDP tunnel device (vxlan, geneve, bareudp) whose link netns is not its
own keeps, in metadata mode, the route to an IPv6 remote in the tunnel
metadata of tc or openvswitch, which outlives the link netns: KASAN then
reports a use-after-free in dst_destroy(), and the kernel can crash.

backport notes:
- udp_tunnel6_dst_lookup() is since v6.7: older trees need
  another patch

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
Vincent Jardin (2):
      udp_tunnel: do not cache a route of another netns in tunnel metadata
      selftests: net: test tunnel metadata after the link netns of a device

 net/ipv6/ip6_udp_tunnel.c                          | 21 ++++++
 tools/testing/selftests/net/Makefile               |  1 +
 tools/testing/selftests/net/udp_tunnel_md_netns.sh | 86 ++++++++++++++++++++++
 3 files changed, 108 insertions(+)
---
base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
change-id: 20261213-vj_udp_tunnel6_md_cache_netns_v1-04ea0dabe64d

Best regards,
-- 
Vincent Jardin <vjardin@free.fr>



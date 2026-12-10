Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904120;
	b=UT8dV0FYYzOBXGJemOe/oGHv9BJjxJHUj5BxFNcj3KPaeRHFtIOVdqU4GoEa4S5ZzkyE
	 rR2iwOk56clAX2o6G7LozyM6kQU79ezMhH2uVdMrSWRTfuAT0cNbll0fNG7ZRW8rNEqQ9
	 WOG1ArE7J5lUMzBIY5OyyZ8ojCL1M4aaQPBeVNQk0L4N9uCVv2SQs4H7JZXkxpTjM3dM3
	 FBdbwf1RzNKPxb2OMJvc925rAxhEI2FJbzxGU3lyvopAh71+EihKqtVdKlus+H+6waL3z
	 sTFqfTpMuIfZdcoyp3RCx8/O77xosCgcE52k1kBqbaZmE+0i5H7BFesTaFz7cYIcPCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904120;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9wtox+DzM/6mLNsoATOBQzl0yk8zKwKboXPdAyeDjp0=;
	b=Pnr8lpu6klYZ94HYuHipHF+4tjd4tzoVlu81zv7HFNxhU8NyoFssqncLrUqNjo3O9cSS
	 /HP4dOnLZQLw1XSV8ckWCRiydbcAs4jdAxY6TTpIe1SvXoc3wkwFPGl0yIfKDa6tqG4NT
	 j2AJ1cBg5YFiT0XxyaQ1xqebOrikAAjymch28Tms6KfdNY+rNRSa6NBmm+bpHRqQNzF0k
	 UeqVmgoxyZ74yDnTHm6xA+uMX1CjTPD4Ql7sadv3Zr0mJQNjDyNZXm3xq9J3t6W0YNy6U
	 W8TtdpFZRPLZMg1E/d/yacbArMG0/Ae6ZuRdZqUkzizKr4y+SNW23ns10UZNLSWDyNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsHMeDLH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2AE606A31A;
	Thu, 10 Dec 2026 12:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsHMeDLH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796904119;
	b=01qbwc8yioDv47RWYLJ5unsLiAOI7T9naAcwpPIsGmE38l3X1FvQml7kApB27ONFf7mm
	 ADXevXXxYoI+NDFEMblepFS4TE/QF2tTjSU7soWoJ1FRBSmy90ctZ+S7TpIECrXiV69KH
	 CNB0G4F36x7FphDDV0yepUmAFiMQvf1ZJSwZXhzn+XRKXTKvg9h4TOBN/7vA5FnHEL+09
	 IB+Y1+hUU6UF7/D5dKOExyixffI7DTMywwP1RnyPfcsnY/vV8WFVKzPEn/f+bbyeUQl1D
	 +PJImzvVCCuxLNzVzj5tTMUISwzZGex0tEoGykxXSbJojaj9HYQnd2dGWyEiThK0GEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796904119;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9wtox+DzM/6mLNsoATOBQzl0yk8zKwKboXPdAyeDjp0=;
	b=xvahzno4uAsXDr7gEheGuxOMQnclmgh74xlFf+N0ELMzR280uQ5/ubLHN87z2V/UMIxj
	 X0J8kg1D9maAEoNTLrBA/BexXaStxnhFUR5iSp/xbMWOtBhO1JDgHrF9b6o8wvyr5FGSL
	 f7R+c5XAYBcflrl4jh6qGq6SvDt7/Ru9rwQGPrjF21xn3Tnq4sP9ioFNqlVYoANx0nGlk
	 UWt1UEG4SfMAaw+BHgOtLoY3bVVKzGYGgMl65S7v2sAlYk9gATxygWqZxGPslzlrFwd+u
	 FOfU4zDE6IXpOvnxlnYvvFAuw6wIrH3aRCqVoXgP7hLVs8ELbmB2pFs0kIy9rbfEnTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A5D51F0092B;
	Thu, 10 Dec 2026 12:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904119;
	bh=9wtox+DzM/6mLNsoATOBQzl0yk8zKwKboXPdAyeDjp0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JsHMeDLH8tHHqkXz6V0NnXyxYhPHZWNZZgwqG+yzC/9iAYQHMha/PW2b3tILcnkXB
	 bSLACNG4MnrY3gduUagYSy4P2GBsqGPme/UVOl1q0j1Of1QrCXLUSgtVHcI9OyKkyL
	 Vt/Qjjr8VSK383ViL2BrHSvgX+kv5YFVO46nsEOJ74JGRoGG0AC/ffvvP4/ECohPPk
	 NkNUpVr/DF4Y4VyYLGd8b1XQjO6hdr01vWF1bZ9BEmJb3Qzsbpmg7q2/fFAASGsJ1S
	 SXdYrsZnhweO/JEjHGGwtO+zTIfmQjK4P8n5mDVYg7OcLewW1NXLnRAyvzY9dy2S3N
	 JfMRo/Qln2KNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B107151FD5;
	Thu, 10 Dec 2026 12:01:58 +0000 (UTC)
From: Ramses de Norre via B4 Relay <devnull+ramses.well-founded.dev@kernel.org>
Subject: [PATCH net-next v4 0/2] bonding: reseed the ARP monitor when it
 starts
Date: Thu, 10 Dec 2026 14:01:50 +0200
Message-Id: <20261210-bonding-arp-reseed-v4-0-9c4f41d83123@well-founded.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33Nwa7CIBAF0F8xrB1TBl4VV/6HeYvCDIox1EBFX
 0z//WHduKgub2buuQ+ROQXOYrt4iMQl5NDHGvRyIdyxiweGQDULbLCV2EiwfaQQD9ClCyTOzAQ
 OtVvbH2+MV6IWL4l9uE/oXkQeIPJ9EL+vS77aE7vhaT5/jyEPffqb9oucGt+mioQGzEaT7pQx0
 tndjc9n8P01EtOKuEw7Bd8lNSthlYi1cdgpayV/kNS71M5KqkreGtla1yBhOyON4/gPhAKA/Ws
 BAAA=
X-Change-ID: 20261201-bonding-arp-reseed-c24c7b5f99f3
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Jiri Bohac <jbohac@suse.cz>, 
 Eric Dumazet <edumazet@kernel.org>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Nikolay Aleksandrov <razor@blackwall.org>, 
 Hangbin Liu <hangbin.liu@linux.dev>, Shuah Khan <shuah@kernel.org>, 
 Ramses de Norre <ramses@well-founded.dev>, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796904117; l=2003;
 i=ramses@well-founded.dev; s=20260817; h=from:subject:message-id;
 bh=H6AFFsfZAO/ArTHrk36rTA0Ymf2aNxin4xrIsngkKV4=;
 b=evzKMZ37lsgPix+gKFNUp8dGpEwvNdCW6lWHBEPjD6MIUEwlS2NwJxQVCIe+DcVpntnWVpxTi
 k+M/zzLs3PjC/mMzlogD2y1+uhsukvsBXh1aMAvC//iwTULm0mk+1+p
X-Developer-Key: i=ramses@well-founded.dev; a=ed25519;
 pk=1vBXHBVeJBMaC+2Zuonl0QQhEgGIQHERyF5RZNnrCmw=
X-Endpoint-Received: by B4 Relay for ramses@well-founded.dev/20260817 with
 auth_id=957
X-Original-From: Ramses de Norre <ramses@well-founded.dev>
Reply-To: ramses@well-founded.dev

The ARP monitor timestamps are seeded at enslave time. When the monitor
starts later, those seeds can be stale and the first monitor run takes
the UP slaves down. This is the follow-up announced in the v5 cover
letter of the last_rx series. It targets net-next because it builds on
that series.

Patch 1 reseeds the slaves when the monitor starts. Patch 2 adds a
selftest that fails without it.

Link: https://lore.kernel.org/netdev/20261030-bonding-last-rx-v5-0-0b9b653f2f94@well-founded.dev/

Signed-off-by: Ramses de Norre <ramses@well-founded.dev>
---
Changes in v4:
- Rebase onto net-next (Willem).
- Patch 2: pick up Hangbin's Reviewed-by.
- Link to v3: https://patch.msgid.link/20261206-bonding-arp-reseed-v3-0-fb916bc02d26@well-founded.dev

Changes in v3:
- Patch 1: require netif_running() for a fresh seed (Sashiko).
- Shorten comments and commit messages.
- Link to v2: https://patch.msgid.link/20261203-bonding-arp-reseed-v2-0-de49c2a3bb1e@well-founded.dev

Changes in v2:
- Patch 1: only give a fresh seed to a slave that is UP and has
  carrier, only move the others back (Sashiko).
- Patch 2: use net/lib.sh (Hangbin).
- Link to v1: https://patch.msgid.link/20261201-bonding-arp-reseed-v1-0-984d4a3991cb@well-founded.dev

---
Ramses de Norre (2):
      bonding: reseed the ARP monitor when it starts
      selftests: bonding: test that the ARP monitor keeps UP slaves when it starts

 drivers/net/bonding/bond_main.c                    |  83 +++++++++---
 drivers/net/bonding/bond_options.c                 |   6 +-
 include/net/bonding.h                              |   1 +
 .../testing/selftests/drivers/net/bonding/Makefile |   1 +
 .../drivers/net/bonding/bond_arp_monitor_start.sh  | 145 +++++++++++++++++++++
 5 files changed, 214 insertions(+), 22 deletions(-)
---
base-commit: 5985a2e69cba41183cdcf35cc7f5295bd8a4300e
change-id: 20261201-bonding-arp-reseed-c24c7b5f99f3

Best regards,
--  
Ramses de Norre <ramses@well-founded.dev>



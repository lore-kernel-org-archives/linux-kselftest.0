Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796120434;
	b=XTOtq/17VwDKN/1ays/EpAtBIjngZmJmeJsuRERBO1CuFB3sKNBtOy4bzzAnbmGxAffM
	 MdXL+IGTfZuvP2Ii+LIU4H4qwDYEaOR7keCOORZN0XJQNDYqcGnE6QhwgUDfe7j9sRBuE
	 keN69I6yrJupLNaZ64WjIgqTYl1SxovT2QXxO2cQY4sqRAJE42uujBi4ANi4LsjCO+YPe
	 aioGO0TplFMlPVsvYvIH/1eu7M1XxQuRqbVJoMhTwiHPCSoMa4t1MJK/V306jQIRpsCPQ
	 0wb8IeaXP/IR6kvK9q0YDRmilq7yDbbSgfwD26XvmaRMiYeCiAHgBgvl/1FWJWMmC0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120434;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=cbJItOj6f+lrjHAy4ArIQrvJPeGs49jK0As+3cCJ39Y=;
	b=JINyF0apCcwM8gUSHh76QSsj/jigesfLlvQNAsN1qUZhLIs6GZmKx5HaauET+fYiAozb
	 kP3enBrFK2sueHBqE3N88CdYHX4QtQLIloMf0fkh+/BfGutsdjF2oJS5nJTmOXOLDyjqE
	 9gzq8+KyLJ259CICRFEMAljkpLZl/CfD1ITkC2pimkQgYtfGhFm1S+oNisy8ph2b4UQ+y
	 7EPs+PMBxpAg0/OjGvyVdQFHPAFi0dV3aB90K9G/2M6j0sAsVTIJgYY+mlS/3rVGqq0k5
	 znQv9b8TPRNVx4rgSGPg6LPvhTpEZoERIX3WSYf0meVdV+pVrrI0RL4wdm6vMzJNDfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3lSKwyD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B47606A31A;
	Tue,  1 Dec 2026 10:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3lSKwyD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796120434;
	b=p8K5uEjb+zoJ+V0YbdjjR5WyT4ek82o6pC3t9EGvM0tHXjw21v07RDGmEA4WCCjXTAEw
	 uREkGxS8iGw/wrw8YXyyg6LZInhw4jg2Q5y5ne0fHXomULxspnOIKbH+b/gczlUk/X32C
	 aJ9TtV33fcxEaGxIauM9w1t0ByoEVZt4FjGFkMNKF1KCiL2C8OBWuY0S3f3B1wGrQkkEf
	 DujBqn7hGEtF9nfIX/CJ2lcrkc95PxOZ1Ywq/63Uowrho+cPQ/bb8sXQFDS8+CrDsTuok
	 bCu6oUl3fvFPr2gGL9e+dmBdBj3JOb18vmzHZ/uD6OsdZLkvcG4LiyEe5ULaSHk/UCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796120434;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cbJItOj6f+lrjHAy4ArIQrvJPeGs49jK0As+3cCJ39Y=;
	b=ChTKPyCovA8+4puaKGXr3xjoGUWKRh9OpUB0tYHf3Zv7MD825BSN/cAvhWfxRruRwgXw
	 +Ti0ebKjbOt8GYk/lnM/GVFeZ3ztQ0WH5cbw8C6RrVXZoQ7f1Ow+sutI06D6+p2H9txDB
	 ir9i+cwSfe4XSOlcOq+BRDLg5k1pxOmZz1WQztnyomyfURR1mFX6nUGCRQL+rStClIikn
	 j67Rgdczu9nDwhkvyZEQekOHzSmMqIZeSaoKHMqGbt61psxWmy/XyJXzmOUnHs/V8Io35
	 kcdAoKfsKu8IfGKeks1VsQEOvoZeU4DQTnSnB3QgtAXN3QUuhHaGjspmMuU/5JwWzvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D4DA1F00893;
	Tue,  1 Dec 2026 10:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120434;
	bh=cbJItOj6f+lrjHAy4ArIQrvJPeGs49jK0As+3cCJ39Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=P3lSKwyD0kD38FYsKnf73xY/LPafVY7x1SeuXOh2AzBVUoB7pK5eFzcDUUXJhFyzg
	 20CyTIRBnwYYmFwwkuAVFtcL29GJLzRXUGA/tgdyWmuC9VQGofKDrK5xMPw8SSiphi
	 xaBMzAbgttQqOrYe/XheEO4VMajD/dmUn99y1f7XGZuq0JlF1ADJMu3dTqsxr0G3J6
	 2oX1e2IDd9JWjXoUhtqS35uM3M9RN6A8dvkRiP7BTKHpHxKJzGW56VC1uwm3ZAunU3
	 hJFS8XGuKrOewHVcmHNWg9l6mXVqJ0l7FD9XBm3Cxz3m9ZC+mNpDnFC5xL99YwtkOb
	 qix/tAJHYgtlQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1B284ECFA;
	Tue,  1 Dec 2026 10:20:32 +0000 (UTC)
From: Ramses de Norre via B4 Relay <devnull+ramses.well-founded.dev@kernel.org>
Subject: [PATCH net-next 0/2] bonding: reseed the ARP monitor when it
 starts
Date: Tue, 01 Dec 2026 12:20:28 +0200
Message-Id: <20261201-bonding-arp-reseed-v1-0-984d4a3991cb@well-founded.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ6CMBAFf4Xs2U1oFQ3+ivFA21dcDwtpiyEh/
 LtVjpPJzEYZSZDp3myU8JEsk1Ywp4b8a9ARLKEy2dZejW0Nu0mD6MhDmjkhA4G9vfib62LfxzP
 VcE6Isv6nD1IUVqyFnofJi3vDl9+T9v0L+zmKY4AAAAA=
X-Change-ID: 20261201-bonding-arp-reseed-c24c7b5f99f3
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Jiri Bohac <jbohac@suse.cz>, 
 Eric Dumazet <edumazet@kernel.org>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Nikolay Aleksandrov <razor@blackwall.org>, 
 Hangbin Liu <hangbin.liu@linux.dev>, Shuah Khan <shuah@kernel.org>, 
 Ramses de Norre <ramses@well-founded.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796120430; l=1465;
 i=ramses@well-founded.dev; s=20260817; h=from:subject:message-id;
 bh=qrC6chQtyf8SUrqUkgE29SuQum0h7JvYRYyUtzMRI80=;
 b=FaqOne/zln3pzcYHmdqeEEOF4mMhsqW3o1eGctisu13wTt005W5MG1EJDY4XjD8300HGVkRDB
 GVGaT2j9WAkCcgbn6qVupn415jvP3Bl6uGZsKJkpmZz5wwh91EAW8wL
X-Developer-Key: i=ramses@well-founded.dev; a=ed25519;
 pk=1vBXHBVeJBMaC+2Zuonl0QQhEgGIQHERyF5RZNnrCmw=
X-Endpoint-Received: by B4 Relay for ramses@well-founded.dev/20260817 with
 auth_id=957
X-Original-From: Ramses de Norre <ramses@well-founded.dev>
Reply-To: ramses@well-founded.dev

bond_enslave() seeds the ARP monitor timestamps of a new slave. When the
monitor starts later, from bond_open() or when arp_interval is set on a
bond that uses miimon, those seeds are as old as the time since
enslavement. The first monitor run then takes the UP slaves down before
a single probe went out.

This is the follow-up I mentioned in the v5 cover letter of the last_rx
series, which is now in net-next.

Patch 1 reseeds the slaves when the monitor starts.

Patch 2 adds a selftest for both start paths. It fails without patch 1
and passes with it.

Link: https://lore.kernel.org/netdev/20261030-bonding-last-rx-v5-0-0b9b653f2f94@well-founded.dev/

Signed-off-by: Ramses de Norre <ramses@well-founded.dev>
---
Ramses de Norre (2):
      bonding: reseed the ARP monitor when it starts
      selftests: bonding: test that the ARP monitor keeps UP slaves when it starts

 drivers/net/bonding/bond_main.c                    |  58 +++++---
 drivers/net/bonding/bond_options.c                 |   6 +-
 include/net/bonding.h                              |   1 +
 .../testing/selftests/drivers/net/bonding/Makefile |   1 +
 .../drivers/net/bonding/bond_arp_monitor_start.sh  | 154 +++++++++++++++++++++
 5 files changed, 198 insertions(+), 22 deletions(-)
---
base-commit: 02e8a63b4685a4321c60d562edabecc097f4a0d9
change-id: 20261201-bonding-arp-reseed-c24c7b5f99f3

Best regards,
--  
Ramses de Norre <ramses@well-founded.dev>



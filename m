Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796552680;
	b=b9EzlqflS0xPgb6pCfaKnH7Yds/ooMktv4ifAYqF1L+STc6oWrlsu5NQb6VWpcohPWbz
	 HGt08AkHhR0ijKBZEgUTJOzSdOM2zFlIbBw/7jgx4wuSojfj2dN4yALA8yuljCjTrlupe
	 KnEF8HYzf/gSAn4TIxlR5+jpgY0L68NP28D14o37goCWhwOj5eXzqQ6rGkJ/r8zoBD0Nq
	 uSXW4z5+roVmoiLs6BLwqfE9gTufeaO4bMK9LgUKyaTwkar07qjhvaL5QoLObzGiMXGtc
	 Rde/eTpVKxVpPRmA/cclc7Oo/NVozg1clhmf00/HFCq7Y16+qdFH2qW4kY0ZHL/sURw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552680;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=O7jrQ+46ogqrr5HqBpaVMT69ITAAB0U2r+qO0w0/Q58=;
	b=wn4dfwTQ6R9mhB1IF9IZaNdDIUKhV+UiFSDB0F7pZH5/vGnW5/2aoXHpXXi8NtUPHTlj
	 XTMa+PqrRyXog0DfpEZob1eudEac41GGuBV/dc5Lqy1ZdAxfXJ+JiB3sjRBCy6XoElSjs
	 AAYt24tmeOZndXjykkNf2OdqO1jr4E2+IoiWp7vqf8PyfEXTclZqBAzp/gHWnXE7WDvup
	 V6V8K270JeVkNgW0kAVatXvKr7ZpmlgrwmFWFAeCPa7Q7OrJklMB/COC9XOlrRAvzxe6E
	 QGSCVMryo1EB/nDvY/z1NlCIIsIhTP2bB1KbZsBIUxEjSTZOjwFvhld4AmtV9i1qZww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNeE58k3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9904C606A31F;
	Sun,  6 Dec 2026 10:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNeE58k3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796552680;
	b=uGt9MEB3a6E1pN2640/Vn/8+vz14w607GwcyW0iBp20p9WqPG3xEa7u3Qn07VrmpQPJj
	 DNGo9im79H7RBEhzoTKOABN/959GFAXX9XrWNP/x15Xei2WNLQcJfXFOT7Q/wBjISvkS0
	 vVeUAqNtIC8bxxyj7CJ28mNGeCVQgHQNOgKjzfqp54v6yDir8yYGG6qhrj3xrObdc+R0Z
	 yIXThEZdF73WvJnnAWf3WhQikmHFLd0fBnp1kvf6NRN+4l1SpOfz/TrVcpqywoaCsu++U
	 wkZzW8ffuJBuj3roj3N047vHU03BvUGQKzSqqmoXU6tXUFlSt/92m3UUebVPl+6YMOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796552680;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=O7jrQ+46ogqrr5HqBpaVMT69ITAAB0U2r+qO0w0/Q58=;
	b=BD9EESryS88J7zKbN0MVlJBu0iiMsdCgsy16vz6opcr8FoQskfMwDLA2Sy0zLaG0FTZi
	 GFioSIlZ/4p3jM0Rrku/pyuhFL0BxwFCPko5J3mv4VLXbDfwf3tBhVkcr6l3NXuEpu35S
	 ZrQxAnSWzabblrwKYkR1HAFjabCdXMBj4K0PcRucRefUb3gXqengTtpkYGQD6m4mVSE9B
	 qSyYqCqKRJ0/6h132Efu7+pixgPGKJsIgT50X5fVPTZ9YsVsnYIF054JxehiFAOH14GNS
	 Vf/IjZY0RJfYNL1lmK8f18YMhR6IW9w5jRL17HLMdB10Da3yJpfubuJYeYa4ZwbVjsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B9A1F1F0093B;
	Sun,  6 Dec 2026 10:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796552680;
	bh=O7jrQ+46ogqrr5HqBpaVMT69ITAAB0U2r+qO0w0/Q58=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZNeE58k3St4kHlO+JTUqOtEVYQ+6Goe8Z5MW/EspZ/fYuHFGO7iMjFZGwMgAIkl9G
	 2vOEWLmL4IfjFPPvx7LE0IDQjvqJI590TcbofaJsdos6cM0LLdSnyPBGT646YWwLyW
	 5UaeTwBwMyk3DJXaaBD/TvhhfAoUj9GA0AUna9mu0wItXtkds26trIyqW8WJ2gevcf
	 WRjzzb6Bteu5pDaPJcAoU3JBgecYaphvuRgog49Vbf1V94vi/0okPNVOcf3Stt9Ov/
	 NFfQVqm7V64x2905G380vPY16ClGYDbQcQs/QrM16gdpqdN8W8qLgnF5DTtWVXbVJ5
	 xS1xfv4JZQQxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 46015506EF;
	Sun,  6 Dec 2026 10:24:39 +0000 (UTC)
From: Ramses de Norre via B4 Relay <devnull+ramses.well-founded.dev@kernel.org>
Subject: [PATCH net-next v3 0/2] bonding: reseed the ARP monitor when it
 starts
Date: Sun, 06 Dec 2026 12:24:36 +0200
Message-Id: <20261206-bonding-arp-reseed-v3-0-fb916bc02d26@well-founded.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NTQ6DIBAF4KsY1p1GwP7QVe/RdCEwKk0DBpTaG
 O9epJsuTJcvM+97MwnoDQZyKWbiMZpgnE2B7wqiutq2CEanTFjJjpSVFKSz2tgWat+Dx4CoQbF
 KneShEaLhJBV7j42ZMnojFgewOA3k/r2EUT5QDau5/nYmDM6/836kufFvKlIoQZwrXdVcCKrk9
 YXPJzRutBr1XmPMO5H9SnxTYknSWAnFai4lxQ1pWZYPzZZwwSEBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796552678; l=1805;
 i=ramses@well-founded.dev; s=20260817; h=from:subject:message-id;
 bh=nDjv/k08RF3M+3ou7tBmbHwgZcYKEGw6aCizjEvRHmM=;
 b=m+MkArTkmHddj15fciEK6RTlsumYnAYl+HV18v3C6cMvJuUMlLE50sS84LhTESRmoKzrIMDMS
 +0j0G9KxbGQAIK7k/rb9VgiQZwijbqIWw961DlbWcRmdHp4vIUQ082I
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
base-commit: 02e8a63b4685a4321c60d562edabecc097f4a0d9
change-id: 20261201-bonding-arp-reseed-c24c7b5f99f3

Best regards,
--  
Ramses de Norre <ramses@well-founded.dev>



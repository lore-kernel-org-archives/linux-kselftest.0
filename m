Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009114;
	b=zuGG6fX7ZGQoK9s2RIu41oSnVW50hAjLSMjSwM9e/MsFus684JsQB4ObHOlzEXUcjh9U
	 iNN84U6sT1B0qHUAutIUpZN2Fjk7jvYLEEHkzBOfEaKSdMa9ZzK+rHaOSH9vP/UjK3K4i
	 H9krqEV2syPPlQXSyJSWw4r2dGahlCHrO4qizkEt6hwuGxvABM/qdhaCOs31a4KTcukPM
	 W5ZDNoVNKbCeWiXaywWGRE88VpjU+7H4EFTwDfoCeEM6SAG1lA2O97bzt5PxS9c/W18kc
	 MGYdVYJ0i/wihKX4DlWX7dZArv+kKFrpNFrbXHQfYmOTzwAS0aJKukdbjWmJ4FSZJQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4OmkJp5UjQAZFvV2mcvSdx42PJKT1IFIV8/YKSm43ww=;
	b=uZemx4AzuvluWFJZd7zPGI7ePhFy+S2pgwyxTs35fwfLCO74uHGQbzvdRLYi+GRFCXzw
	 CVdcuUjc5tDY6dtSSmeaEgcTFgOAnWylNSRHzZijIW2aCuv0/wYEbRgk4+Cy4kZ/ZH9DU
	 46fm74ILLrbzl955Hqn7x7XuKPTokpe/NH/uCKusHSLgfJMDtOP6Vx/xZaBeT7rJRraKJ
	 9vhsV9Wvl4v+h1dC0E/qad2DIrf0vCSIuen472+aYvbUGTm6Ho06JSwFOcEnD/mSOuaDP
	 lYiEvcJa+GrvV4+hL+m+oPaDLpy3i+EeApBeegDBIvcBzsj6qKosXqQsD/cosuSsKDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeV8Fd35;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCD660A380D
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 06:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCD660A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeV8Fd35
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso14700325e9.3
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 22:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009112; x=1798613912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4OmkJp5UjQAZFvV2mcvSdx42PJKT1IFIV8/YKSm43ww=;
        b=FeV8Fd357UNetfW0rV1+kv8qpGr/0ieKAP9x71o9mx/UKDn0OKIvZqSSMAcUCIWznX
         iYbi8zClXShe1XVCiIS1JoYyKdUDQd0Jb502e/LA973DNoq7Rozds6JHMrZakVkjr35q
         gpX4Us4ZkODvwuT/v6docIB7guCfS2KpqzQQM8eV6ctBKXNivxNtsb67/RK586Qt99m+
         dp1s3W3E+DdwSxQBxzbvlyNfPBPK3a6/JIkXkgV9UuF83gJcMLqtsf3Jjz+Yv+gaUrCB
         xnKhE0mjNoAvPEyXpKkDdOUxdBo/EuVZ1ISRKneAxOVY7vkPy/wKR9aQJGBCpwwkQPER
         DuEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009112; x=1798613912;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4OmkJp5UjQAZFvV2mcvSdx42PJKT1IFIV8/YKSm43ww=;
        b=hIUWwO+YGJKb/VXC2PBP/mt4x9xH3oQGwuUL8BvxktGQh/9gCCr4INlDHe58jYxTJE
         kvcKWSxaFTZP5g0OSJ18Lj/sy4NNzVa2TMikxVpryqW+PEG/dIPw5yz5q001DThjRwI0
         m8yw+cWFw0HQr4CdgtSXPpRIIGjfU50WZSEaz1PuK8C1VWNmCe1+yjvABq9xrdLj995q
         pZ9v0YiS3CqYFhL2Nk41b7MMWWLMnZ6BdQX6jvPrWRqyvdSKSr10EKf2dJsBXl2T74Sc
         eA3nDwAHFiKXrW3zobxq9HE6V9H3PJyoQrjbJkoSicHUVKbqvcsb2pF2WPvEKM7mAYcL
         HkTw==
X-Forwarded-Encrypted: i=1; AL+hErFyC+ccN9tQZkjiEOUflW3DKbRX3huNXpssqY5M1dMdvOkJGppH5dgAZcQW4JUla0MLUPJAqwYN9aaJitU0/2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAlLqD2LCivIpon/vrVARfmEVNGX0F0vR3FxQYsBbQ6HVPlqap
	TZKPUSLw6cDSkdexPKYyrt1+G1T193JNmi6D7t8RgeaahYhvspEg4nxY
X-Gm-Gg: AZFdTZdtTt7hH6sG8vow2HDFKqAQ+azs4iLm2Or1HxG77BfDWEkXclsbcVjM3zwJiSY
	bKpIkYWahdPyv4oU1S8YBwHkg0IqXAEv2w/jOqJLWiwMzsYMFdfmceQv+kg6phhQ9Cz7P3A88aV
	hQE5tSCQpTYL0RT4PBGTdZllIJxI5OyDjjiMiKaetChcMBii3doJuy63Kgkz95Xg2ic5Fkt+tfO
	xJWD+aAE4XzyG2cbABUwkR+skS7PLM52VDtl1GK6znE9CgK/wy38AugqXhQpW/L8giHsdlcBFQj
	M1OmaXeXrqr4BjLugvZV+6NGTABzl5UMpTCeszA5UXZhVfFbnpvcCBmH2uE5g70J1pec8v0QMbn
	359Ev4WP+spAsqY6gDZm49vOoOC9o6I3Xk6T0nj0p6ukH1STlRdvM0sUv7ghIhfmPnR9iLW7jIt
	PE3BjJskwjHBZlTAAHTlt/0ksS6hqDmBUn9lqtt4qUVovPYRKwOzdqmQAcCWVD5B0NPnQO/ttkQ
	86JSHT7dbJB3RKu9KhAKCKAD7dxqmrLXRT2BQkq2gVZ6oVj2shcLCNNkrB3jNpILlLzewi3PEey
	E2Or42ds0aFOY+cUWImbZOJmwhTJb+9N4xrgGlv6/qjSNIy3BldXEoDwA7msAiWO57IesYiEIcT
	LiNEmVlzNEscTIK6KrjT+XrToDt0x0Bwyw5VzI/v0ZsIv2w4=
X-Received: by 2002:a05:600c:37c3:b0:4bd:cc46:8669 with SMTP id 5b1f17b1804b1-4bdcf8d62f3mr87679525e9.22.1798009111725;
        Tue, 22 Dec 2026 22:58:31 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it (host-5-99-65-66.business.telecomitalia.it. [5.99.65.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm24504339f8f.12.2026.12.22.22.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:58:31 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: netdev@vger.kernel.org
Cc: Michele Dionisio <michele.dionisio@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 0/2] net: arp: let broadcast ARP replies confirm reachability
Date: Wed, 23 Dec 2026 07:58:05 +0100
Message-ID: <20261223065811.94575-1-michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A Linux host that resolves a neighbour which answers ARP requests with
link-layer broadcast replies never gets a confirmation of reachability
from ARP.  The neighbour entry goes STALE -> DELAY -> PROBE, the replies
to the unicast probes are ignored, and the entry ends up FAILED and is
resolved again, every few seconds if no upper layer confirms it.

Such replies are not a misbehaviour of the neighbour: RFC 3927 section
2.5 [1] requires them for IPv4 link-local addresses.  The problem was
found while making our embedded devices compliant with RFC 3927, and
verified also with third-party embedded devices that already answer
with broadcast replies.

I also tested Windows and macOS as the requesting host: both take the
broadcast reply to their own request as valid.

Patch 1 lets a broadcast reply confirm reachability when its target
hardware address is the address of the receiving device, that is, when
it answers a request sent from that device.  Broadcast replies to the
requests of other hosts still do not confirm anything.  The check is not
limited to link-local addresses, because the target hardware address
proves the same for any IP address.

Patch 2 adds a selftest.

This was patch 1 of an RFC series that got no comments [2].  I am
posting it on its own because it fixes the receive side with any device
that follows RFC 3927, and it does not depend on the rest.  The other
part of the RFC, a sysctl to make Linux itself send broadcast replies
for link-local addresses, will follow separately.

Whether Linux should send such replies was discussed in 2006 [3] and in
2015 [4], and the objection in 2015 was the extra broadcast traffic.
This series does not change what Linux answers: it only affects how a
broadcast reply is handled when it is received.

Testing: the new selftest was run on a UML kernel.  Without patch 1 the
two broadcast cases fail (the entry is in DELAY after the resolution,
and FAILED after the probes), with patch 1 all 5 cases pass.
net/ipv4/arp.o was built for x86_64 with W=1, allmodconfig and
allyesconfig, without warnings.  The change was also backported to a 5.4
kernel, with the rest of the RFC series, and tested on aarch64 embedded
devices.

Tool disclosure (Documentation/process/generated-content.rst): the
selftest, the commit messages and this cover letter were drafted with
the help of an AI assistant (Claude, Anthropic; see the Assisted-by
tags), which also ran the UML test and the builds above.

Changes since the RFC:
 - only patch 1 of the RFC, code unchanged
 - commit message: describe where the problem was observed, why a
   pending request is not required, and why the check is not limited to
   link-local addresses
 - new selftest that does not need the sysctl

[1] https://www.rfc-editor.org/rfc/rfc3927#section-2.5
[2] https://lore.kernel.org/netdev/20261211074049.10123-1-michele.dionisio@gmail.com/
[3] https://lore.kernel.org/lkml/443690C9.5090500@avtrex.com/
[4] https://lore.kernel.org/netdev/55AE5958.3020009@gmx.de/

Michele Dionisio (2):
  net: arp: let broadcast replies to our requests confirm reachability
  selftests: net: test which ARP replies confirm reachability

 net/ipv4/arp.c                                |  24 ++-
 tools/testing/selftests/net/Makefile          |   1 +
 .../testing/selftests/net/arp_bcast_reply.py  | 146 ++++++++++++++++++
 3 files changed, 168 insertions(+), 3 deletions(-)
 create mode 100755 tools/testing/selftests/net/arp_bcast_reply.py


base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974855;
	b=HpArh0EgNeKROdP0MJyWhWcjMciODaVHwvPK2SOrqlBqFS6Iz9GuBhPB5Y82/1jqzFWW
	 5GTbFA8wyMn9chJs/jzC3l7B8xUS28kHYgvBk1nxmk0Ne43vP2t3Qj8AK0sHC5Zv0jAA9
	 C2RTW7ZkTnOiW2xMAKOjkK7QNFMsHM/h8/niIYM6Lz+nxySE93cN+womrDUJOO6NjqBJ1
	 8T5c2CHl2dSl9LWwvsbZ9PiQahxp8/F1ngas1AmH0mIWeW/ys8JQy3EyUcQ5Sfm00jxA5
	 MxI/OtZn1RfkX+Fl3EnpUkgLW0Q6n13ijD9AsT2cULc0X8TCyBq6Fd3DtqkPpzDlgvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZFiqQ0P2LqOSLTiQEC5JnZ+7fVejYwW1Cq+ONOy+SyI=;
	b=GhG+OpH64IVoYKW+GhM+z03mDTXEB5GpKW+f2eT+DU0/w9Hg7+Oa/jYKDHeM5pQ0PWti
	 HnTPByDdTEnVKwEWbA73GmkKh0ewyQ67o+4ATZEf7yVGXZW2wKEupBgYgngR0A4FmSRGz
	 Oyhh+J0LJLZoXfYRu5o6rMjq0RYD69EHCKa6eupfJW7DVTWWkMqVS+1w+426EnGpnCLMr
	 7fimz/xMTmFm93dYJVuZzRO7KugcBJ6rVnXh9fBC6vMqai+NWMAduKw9S/21yIbFH6eiD
	 6/zamDJiwD6ck4GZGv8zA9lQnPqTQL2IQfUqzvV+18LlWpfvdOd7Cwtd4nM7DRUC6xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZRzYDti;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CF8606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 07:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6CF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZRzYDti
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so442413f8f.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 23:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974853; x=1797579653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZFiqQ0P2LqOSLTiQEC5JnZ+7fVejYwW1Cq+ONOy+SyI=;
        b=GZRzYDtiSpqWrdLMph6HMCmpd1RQldaIT9OgGF4+LUxVDsmnLwF0OZ96s8+3q2Apq3
         Z8/5mNm90gbGo7b0zswhe/up+4R9eqsHaZT1X0183MNExZu8AX/WmDgpQMnajQxWOA+7
         63rQFP1dsV9YbxogUmMLFS4gZjDfPI2eX3i5s/sTSIg4J5dFLTKAEVynd9KaUgudX94T
         i5j/ZxVQgaq/xZwMfOgPVVaBm6LUM0VBLUgMr3xOAy8t3IM0vC+uFdbwVxcklV3vCQTQ
         IORGdH7gtWa2B40X+6lA3mtyY/jSIhGcGnMJC6MaaBbDu02PIB9LrjmF0hSph0/rkBpS
         rR6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974853; x=1797579653;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZFiqQ0P2LqOSLTiQEC5JnZ+7fVejYwW1Cq+ONOy+SyI=;
        b=XVamx0UDB+R+vWk/yWNotbuEfrwC22WtXbyxENb0tYZp+QdugBic+21SbpXhFbfiv+
         i0GuLlJVJI+WRWE9hSyJkXQHZgOTUPjFb5jgjnw/eVekBLGJiHd22fy4v/KWksHNVxnp
         h9q7LJEVU2ONSJN+JWYLyCpLxlzYzUFsW0Z0GZH+ZN4gwTzfn2iGEgm7XlRkBpzaE1CH
         fD1n9uSkXYpk5zZMIVosg8wNvFDTDuw/52umfaWGvNnL7Q5/jIYx6T8ogkdg6bVWvPMH
         4zseFxy0kWCX3Ms98nfB6eAXJHlGyVSi2tPR+4nTLZKlUqd5gCBw9x2HiVFNveMfhrzv
         0hXA==
X-Forwarded-Encrypted: i=1; AL+hErFDRP03ftSydfyiS/EP4wv9D1rFydlJ5PewkAtIJc2P+1hKzPy8B4RnQYqXcMr0kvaAFU/F0YcYzEzku5ImHLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPgDSFaeycjokSWYuRQMisfmynKn7yuTNLMhepGhjk0eEPTeD2
	fSEToD3HhWsL6zvuzP5mg6Kh85aMQDyiFINFaF+V5JtCYALBZ9a8alC3
X-Gm-Gg: AZFdTZdVDV27+W/ZPdSbRBDN7SCAISy1xZuEKuAxW8OV/p6NqeKwEuitz5lUci5Xdca
	dZN9qk5jvftyTeiL7KoBQIzskn7qT4Ca6vZChkiNd1vehABfZvQmyUBuLr+Q3OizB69zIf9Bjt/
	U/3f9s2RbOaOeqJFJ7t1XnCRGjQ5K5QJzuCFDSDHNt3uGztuMmWdAppyaLy6lOgORcu83cmjNKI
	bKNuxNDTibWZ/Pr5yXQbpVYx49XEPbigNoB9+k1kAd4knS4WpQae9jTTmZawW/w5AEQPIi7ETNb
	pr96LIzBD5lCCSxvB4vhzR5x+innURiSgfgg3WUsxD+QBFCnIT1ddyUmiIxuU4TkIK31LD7nfqh
	lXi8DX+f7z+lS9UbHX5uMPellNhoJm3FPboXEEU8ltEMMHrTqEIuVtakURCOc6j5qLXp3jBtHSO
	pudFObblKFmuS0q/qyRR7lFMst3Ydj9lYhz/12z/Zt3UYcJl7oztwuFmUrGDVwQDr2Ucy9+nas/
	9LnDfsMuVCi1ip2K9HAu3DlA0Dq3v7+dEaEqOUpuVbRKBxRJjrEwVopMyqsa6+wqh6xn7C80BJ1
	E9ycZj/wG6W0UywBphC/jLfaBcTKY+kQYzqRur8MeCpCRxFlwuXTYdsPfg==
X-Received: by 2002:adf:e19c:0:b0:48b:1296:52ec with SMTP id ffacd0b85a97d-4e33ddecda8mr2619887f8f.18.1796974852990;
        Thu, 10 Dec 2026 23:40:52 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it ([151.40.37.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm3678172f8f.11.2026.12.10.23.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:40:52 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: netdev@vger.kernel.org
Cc: Sowmini Varadhan <sowmini.varadhan@oracle.com>,
	Michele Dionisio <michele.dionisio@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC net-next 0/4] ipv4: broadcast ARP replies for link-local addresses (RFC 3927)
Date: Fri, 11 Dec 2026 08:40:42 +0100
Message-ID: <20261211074049.10123-1-michele.dionisio@gmail.com>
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

RFC 3927 section 2.5 requires that all ARP packets, replies as well as
requests, that carry a link-local (169.254.0.0/16) sender address are
sent using link-layer broadcast instead of link-layer unicast.  The
purpose is that every host on the link sees the claim on the address, so
that conflicts can be detected, including after two partitions of the
link have been joined (RFC 3927 section 4).

A concrete case: hosts A and B end up with the same link-local address
and never talk to each other.  Host C sends an ARP request for that
address and both A and B answer.  With unicast replies only C sees the
two answers, and neither A nor B learns about the conflict.  With
broadcast replies, A sees B's reply carrying its own address as sender
(and the other way around), so the IPv4LL daemon of each host can
detect the conflict and defend or give up the address.

Linux does not broadcast ARP replies: arp_process() answers to the
requester with a unicast frame, whatever the address is.  This has been
raised before without a change in the kernel:

 - 2006, David Daney posted a patch to net/ipv4/arp.c that sent ARP
   packets with a 169.254/16 sender as broadcast
   https://lore.kernel.org/lkml/443690C9.5090500@avtrex.com/
 - 2015, Sebastian Fett asked on netdev why link-local ARP replies are
   not broadcast, as RFC 3927 requires; the answer from Sowmini
   Varadhan was that broadcast replies are noisy and should be avoided
   https://lore.kernel.org/netdev/55AE5958.3020009@gmx.de/
   https://lore.kernel.org/netdev/55B72B43.9060400@gmx.de/

Linux also has a problem as a receiver of such replies, which exists
today with any implementation that follows RFC 3927: a reply received
as link-layer broadcast never confirms reachability ("Broadcast replies
and request packets do not assert neighbour reachability").  A Linux
host talking to such a device keeps its neighbour entry out of
REACHABLE: without confirmations from upper layers the entry goes
STALE -> DELAY -> PROBE, the unicast probes get broadcast replies that
are ignored in PROBE state, and the entry ends up FAILED and is resolved
again.  We see the unicast probe 5 seconds after the resolution in a
capture taken on a Linux 7.0 host pinging one of our devices.

The series:

 1. Fixes the receive side: a broadcast reply whose target hardware
    address is the address of the receiving device answers a request
    sent from that device, so it confirms reachability as a unicast
    reply does.  Broadcast replies to the requests of other hosts still
    only set STALE.  The target protocol address is not checked, since
    with the default arp_announce=0 the request can carry a sender
    address configured on another interface.
 2. Adds the sysctl net.ipv4.conf.<iface>.arp_link_answer_broadcast,
    default 0.  When it is 1, the ARP reply is sent to the link-layer
    broadcast address if the address being answered for is configured
    on the receiving interface with scope link.  IPv4LL daemons
    (systemd-networkd, avahi-autoipd, ...) already configure 169.254/16
    with scope link, so the extra traffic is limited to the link-local
    addresses.  Addresses with any other scope, and proxy ARP replies,
    are not affected.  The objection from 2015 is valid for networks
    that do not use IPv4LL, which is why the default does not change.
 3. Adds a selftest for 1 and 2.
 4. Adds arp_link_answer_broadcast=2, only for the transition period
    in which a link mixes hosts with and without patch 1: the reply is
    sent both as broadcast and as unicast to the requester, so that
    hosts without patch 1 (any Linux host today) still get a
    confirmation of reachability.  Once the requesters have patch 1,
    value 1 is all that is needed and value 2 only adds traffic.  The
    unicast copy is not what RFC 3927 asks for, and it doubles the
    replies, so it is a separate value and a separate patch that can be
    dropped.

I am sending this as an RFC because of the design choices and open
questions below.

Notes on the design:

 - The scope of the address is already used by arp_ignore=3 to decide
   whether to answer, so there is a precedent in arp.c and no new
   per-address state is needed.  No userspace tool has to change to use
   it: it is enough to set the sysctl.
 - I did not key the behaviour on the 169.254.0.0/16 prefix
   (ipv4_is_linklocal_169(), as the 2006 patch did): the prefix alone
   does not tell an address claimed by IPv4LL from a static address
   that was configured in that range, for which RFC 3927 does not
   apply.  The scope set by the IPv4LL daemon does.
 - I considered a dedicated per-address IFA_F_* flag, which would
   decouple the behaviour from the scope.  It would need support in
   iproute2, systemd, avahi, NetworkManager, etc. before it is useful.
   The limitation of the scope based approach is that a scope link
   address cannot answer unicast while the sysctl is enabled on the
   interface, unless its scope is changed (which also changes the source
   address selection).  I would be happy to hear if this is considered
   too limiting and if a flag is preferred.
 - RFC 5227 discourages broadcast ARP replies in general and does not
   update RFC 3927, which is why this is opt-in and restricted to scope
   link.

Open questions:

 1. Is patch 1 acceptable as is, or should the confirmation also
    require a pending request (entry in INCOMPLETE or PROBE state)?  A
    unicast reply does not require it today, so I did not add it.
 2. Is patch 4 worth having, given patch 1?  It is not needed once
    patch 1 is everywhere, but devices that run IPv4LL will talk to
    hosts without patch 1 for a long time.
 3. Not addressed here: with the default arp_ignore=0, Linux answers
    ARP requests for a scope link address on any interface, not only on
    the one the address is configured on.  Such a reply is sent unicast
    even with the sysctl enabled, since the address is not configured
    on the receiving interface.  It would probably make sense to always
    handle scope link addresses as with arp_ignore=1; I left it out of
    this series.
 4. Also not addressed, so the series does not follow RFC 3927 to the
    letter: section 2.5 requires ARP requests with a link-local sender
    address to be broadcast too.  Linux broadcasts the requests that
    resolve a neighbour, but the probes that revalidate an entry
    (ucast_probes) are unicast.  In my opinion broadcasting them would
    cover a case that is already covered by the broadcast replies: a
    conflict on the target address shows up in the broadcast reply to
    the probe, and the address of the sender is published by its own
    broadcast replies whenever a neighbour resolves or revalidates it.
    Broadcasting the probes would instead add a broadcast per neighbour
    every 15-45 seconds.  Who wants to follow the RFC to the letter can
    already set net.ipv4.neigh.<iface>.ucast_solicit=0 and
    mcast_resolicit=3, which makes the revalidation probes broadcast.
    That has to be set when the link-local address is configured and
    applies to all the neighbours of the interface, but it is a corner
    case.

The reason for the series: we ship embedded devices that use IPv4LL
(configured by systemd-networkd) and rely on conflict detection, and
we want them to follow RFC 3927 section 2.5 when answering ARP requests
for their link-local address.

Testing: the series was developed on v7.4-rc6 and rebased on net-next.
Each patch was built for x86_64 with W=1, and the selftest was run on a
UML kernel with the whole series: all 6 cases pass.  With the change of
patch 1 reverted, the reachability case fails as expected (the entry is
in DELAY).  The full series was also backported to a 5.4 kernel and
tested on aarch64 embedded devices.

Tool disclosure (Documentation/process/generated-content.rst): the code
of the selftest and the commit messages were drafted with the help of an
AI assistant (Claude, Anthropic; see the Assisted-by tags).  The patches
themselves were also reviewed with AI, to look for corner cases such as
the one described in open question 4.

Michele Dionisio (4):
  net: arp: let broadcast replies to our requests confirm reachability
  net: arp: add sysctl to broadcast replies for link-local addresses
  selftests: net: add test for arp_link_answer_broadcast
  net: arp: add arp_link_answer_broadcast=2 to also reply unicast

 Documentation/networking/ip-sysctl.rst        |  25 ++
 include/linux/inetdevice.h                    |   2 +
 include/uapi/linux/ip.h                       |   1 +
 net/ipv4/arp.c                                |  82 +++++-
 net/ipv4/devinet.c                            |   4 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/arp_link_answer_broadcast.sh          | 242 ++++++++++++++++++
 7 files changed, 348 insertions(+), 9 deletions(-)
 create mode 100755 tools/testing/selftests/net/arp_link_answer_broadcast.sh


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

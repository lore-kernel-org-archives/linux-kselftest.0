Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928528;
	b=IUL5msHjfN8aYbOFZDONC5g/HQCCRwzn70fMxkjPWmQduObTH0HaKieVeI+rpGjdmItB
	 fyTDSo4CE7i7dAakvuSZP9kM/BRwqfFY+xg19IncYpP+xbs2305CO1dkOBlbO4TDVnGG+
	 6mQvHf0qKYl01JzcUjDakKzUy7/f4v9dS/vsWS1rfon9RUaPVJ88prA4xcxRaHCbld26n
	 lVqy2BfjnjB1DzT1TvzOj4ziQgklFFlwSzmcTSVJyBKFlB1I16fwWPYNPjOl2BKAzh0sM
	 ZjyO7VM7+Ht9UjCMU/PKIWjlzn78qOPOe7mTsI/VkJMuw0o60Adjvr5n55L48Ln3/Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8hrwW7gTJFr0Slxhv/kKzEsN08JNVQpqvaL3rL9W6m4=;
	b=u0FcQcDbi6MZ5Ffr4OtNYtVCyrGVJb2KO5jRNLPEhNBxJhTKwLqe4EhfqnjBvmAHn64t
	 +fvk9GCBk9JHTZKEfQZdTpkzQ/3O22YnPxQP65LXd0g363Ve4CNJh1JGfsJI45F+BmqLH
	 Yz0zBg1mfB0DO6dq0whnZtAciR4p+Gds7kBgOL8XNcxVZzteXtD4N+Y8TuWJYBcbdefxc
	 qCw/ugSdXONQnPeYmUaYoL/0uk67ifVlbCMDHUe5DLDhMumxEAE8CnDTKP+Bk/yCG1+b3
	 tOjPF/pqbGkC5LZrKTjY5M93gSdGdydLWdMLv5XGYxasdqgtIMpTgO18NzhWe1938pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GUtoxZHN;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6510D606A33E
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6510D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GUtoxZHN
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so42677a91.2
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928527; x=1797533327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8hrwW7gTJFr0Slxhv/kKzEsN08JNVQpqvaL3rL9W6m4=;
        b=GUtoxZHNmvfb6n8nPMbnkrJ1CZmVi0RgjRTtD2I8ENMVkMcndFf+q7rd++QQDQsmYb
         4PsHGOm6MnCiSFG+NWtaAZ0sVqxsbVZCMWjYd2reCczFenBuKgd8tm1CN54ZhnDiA4mr
         boEnuC1B1FzBbh0NET7IR1qqlFsCTrYo5DY6cT9cZaeXKx3BCOvlIv6CChTJiCPaFxMd
         pwnt8vgxkqzRtSiuWlho+060f44Neaw37i/jEfIFlSLyJKzg8OHFsiMt0FzQbqY1UlSa
         dOu7Hq3GGGf2TA0gw2pyukjS/4qE7zG5ik4hkeOZN0RCW1xGDlflfyxax5r9WKOfYUwb
         R7IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928527; x=1797533327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8hrwW7gTJFr0Slxhv/kKzEsN08JNVQpqvaL3rL9W6m4=;
        b=wcgFYa9OoA5ocMM8AtfX2+z3wshWLQI59uowOeMrOI6owxNf5uIRVWIrkjWRr9IQdL
         DXY0T/BuLvsm8A6ZbWB2VSrxnvg0KXykSgOD+6eA/pMb+Sv4r5Abkhz5e04lm693wNXu
         ucOYvLnmLfvwT+ps7X3X8U7Eh3yylsR2HAcgoQhUsxCwcB/UaCY61mDVPyWTBpmr5e0r
         vD/4nKU5/+O4HW7cOncF3kSkr1d+c/y18mRou0gkpfzoAKByt59BEiBT/LRqqkhP41qH
         u8BYLeqAKHG2PZsxxsFITGk7wOF6b3j+f2pNq22pa7UoaDC0MYNckeMECkj4sf4uaP1n
         PpTg==
X-Forwarded-Encrypted: i=1; AL+hErFgP0IrLsojr6opszV6bAP1FLGvJ4BSfOI7zmMn919DbaG1AiJtkyWhcpXeZhhB1AqkOf8ZvAW4bumXVGmxNV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo3z2CMfXzS+drqQf5Y6e2NBJY59B4L6K22fnnJ5PRdrH7U8so
	m7TuxjSePLb2U4L2FUju3IG8Z93ZyKlcW/xLOD6QZ8GjqHsyd7IHVixgj53Wf0S0FkSkzkY+45t
	3I4XCMAJLH0hKYBYSf9uNoL8F/tuL1JDb5Fti
X-Gm-Gg: AZFdTZcKHWP9opqpphDm+8qX43KVOtBjGNL9Y5UBGfKvutCk47ftJhTr0V2Jf5ClRS9
	2r5NEpy3dMkCQfVrMm4Wu38ylZoKF3/vznRUUqEfyNEnVbB6BbZeGaeCGwu1k5jnPe8QuX2CoMF
	Eq5efO8zybWlRF2PwcifZP/738jzdEU7DKCq/2rpw2lp8C2TUbzb/Z1NoVl3yAQOIbQHHZZv5Ls
	5rmg8RltdPjhTtIqW+cahrKGaZjLXfCVQTrj27PABZKtwjU6dEy+Jb4j8N67Wv05aZlAWiJ4fM1
	PQDilKj8NmwdOZ2EDHGCXxhxtUZqcFdL1fntMzkNYhBn2t02cL/BHS8NrNJjJ7mImAb0i8MA+/l
	aQiVLHayIurFWOZhh8DHLy2qKR8bX+LL0PxM=
X-Received: by 2002:a17:90b:528b:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b86f71b2e4mr6047188a91.58.1796928526611;
        Thu, 10 Dec 2026 10:48:46 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b9985566sm52592a91.4.2026.12.10.10.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:46 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id EAB91400B7;
	Thu, 10 Dec 2026 11:48:45 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id E4DE0DCE176; Thu, 10 Dec 2026 11:48:45 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>
Subject: [PATCH net v5 0/8] tls: device: don't put offload plaintext on the wire
Date: Thu, 10 Dec 2026 11:46:49 -0700
Message-ID: <20261210184843.1791918-1-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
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

On TX, skb->decrypted marks data that still needs device crypto.
Patches 1-3 make that mark reliable and act on it:

  1. Keep TLS offload data out of unmarked skbs in
     tcp_sendmsg_locked(). A send() racing with setsockopt(TLS_TX)
     could get past the write queue fence and leave the next TLS
     records in an unmarked skb.
  2. Make kTLS software fallback encrypt only marked skbs and clear the
     mark on its output. A second pass at a bond slave then leaves the
     ciphertext alone.
  3. Require the mark for NIC TLS offload so the NIC does not encrypt
     fallback output from an upper device a second time.

Patch 2 depends on patch 1 and on commit 7a4b2f431908 ("net: don't
fragment decrypted skbs"), already in net. Without them, TLS records
can reach the fallback unmarked and leave in the clear.

Patches 4-8 add the regression tests
and the helpers they need, and patch 6 documents in the README the
dedicated port its bond tests need. The tests use the bond and macvlan
options added to drivers/net/hw/config.

We found the bond issue by manual inspection. Sashiko raised the
upper-device case during review, and we confirmed it by inspecting the
TX path. Chris Mason's review bots found the setsockopt() race and
reproduced it with a module that makes veth claim TLS offload.

On two mlx5 hosts with TLS 1.2 AES-GCM-128, before the fixes the idle
bond-bounce and macvlan tests returned mismatched echoes and the
in-flight bond bounce made the peer fail decryption with EBADMSG. All
three passed with the series. Plaintext exposure is inferred from the
code, not a wire capture. On the same hosts, a single run of patch 8's
race failed 22 times in 30 without patch 1 and passed 25 times in 25
with the series, so the test runs it five times. PSP and other drivers
were checked by inspection only.

Backport 7a4b2f431908 and patches 1-3 together, in order. Patch 2
needs fc6d80eb5044, already in 5.10.y, 5.15.y and 6.1.y. Patch 3
relies on patch 2 clearing the mark on fallback output, so do not
split them. Before v6.5, TLS offload data goes through
do_tcp_sendpages(), so patch 1 needs the same check there, and the PSP
condition goes away where PSP does not exist. Before v6.10, check
skb->decrypted under CONFIG_TLS_DEVICE. Before v6.5, the TLS offload
helper takes a socket, so patch 3 must check the skb at its callers.

Changes in v5:
- Add patch 1: a send() racing with setsockopt(TLS_TX) could put TLS
  records in an unmarked skb, which patch 2 then sent in the clear
  (Chris Mason), and patch 8 to test it.
- Drop v4 patch 3, the start marker bypass removal. It changed no
  behavior, its warning could be triggered by the same race, and a
  cleanup belongs in net-next.
- Patch 4: also reap a command still running when an exception aborts
  its bkg() context, with SIGKILL after the timeout and without resuming
  it, so that TimeoutExpired no longer replaces the exception.

Changes in v4:
- Rebase on net and drop v3 patches 1 and 9. The fragmentation fix
  (7a4b2f431908) is now in net; patch 1 lists it as a stable
  prerequisite.
- Document which skbs bypass NIC TLS offload after patch 2.
- Keep ordinary background commands in the runner's process group so
  they still receive its signals. Give the bond link-up worker its own
  group so the test can stop it and its child on timeout or interruption.
- Require a dedicated port for the bond tests. Restore the configured
  addresses and check peer reachability from each one instead of
  replaying host routes.
- Cap the client's RTO only for the in-flight bounce. Skip that case if
  TCP_RTO_MAX_MS is unavailable.

Changes in v3:
- Add patch 1: IP fragmentation can strip the mark before TX
  validation, so patch 2 needs it, also in stable.
- Patch 2 (v2 1/3): code unchanged apart from comments. Say how the
  bug was found, and correct the stable prerequisite to 5.10.x.
- Add patch 3: the NIC re-encrypting fallback output from an upper
  device (Sashiko).
- Add patch 4: remove the start marker bypass that patch 2 makes
  unreachable.
- Replace v2 2/3 with patches 5 and 6: kill the whole process group
  of a command that times out or fails to report ready, not only the
  direct child (Sashiko), and add the bkg() timeout as its own patch.
- Patch 7 (v2 3/3): wait for slave and bond carrier and for the peer
  after a bounce (Sashiko); check IPv4 before building the bond
  (Sashiko); fix the -T help text (Sashiko); verify that the NIC's
  routes come back on cleanup; run the bond tests last.
- Add patches 8 and 9: tests for the upper device reroute and the
  fragmentation fixes.
- Add this cover letter.

v2: https://lore.kernel.org/netdev/20261119191341.4089157-1-rjethwani@purestorage.com/
v3: https://lore.kernel.org/netdev/20261204235642.36653-1-rjethwani@purestorage.com/
v4: https://lore.kernel.org/netdev/20261209030310.1207320-1-rjethwani@purestorage.com/

Rishikesh Jethwani (8):
  tcp: don't add TLS offload data to an unmarked skb
  tls: device: keep tls_sw_fallback() from encrypting its own output
  tls: device: don't let the NIC encrypt fallback output again
  selftests: net: py: reap commands that fail to report ready
  selftests: net: py: add a timeout argument to bkg()
  selftests: net: add TLS offload over bond tests
  selftests: net: test TLS fallback after rerouting to an upper device
  selftests: net: test TLS_TX racing with a blocked send()

 Documentation/networking/tls-offload.rst      |   4 +
 include/net/tls.h                             |   3 +-
 net/ipv4/tcp.c                                |   8 +-
 net/tls/tls_device.c                          |   4 +-
 net/tls/tls_device_fallback.c                 |   6 +
 .../testing/selftests/drivers/net/README.rst  |   9 +
 .../testing/selftests/drivers/net/hw/Makefile |   2 +
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../selftests/drivers/net/hw/tls_hw_offload.c | 478 +++++++++++-
 .../drivers/net/hw/tls_hw_offload.py          | 681 +++++++++++++++++-
 tools/testing/selftests/net/lib/py/utils.py   |  82 ++-
 11 files changed, 1228 insertions(+), 51 deletions(-)

-- 
2.50.1


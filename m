Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754820;
	b=uJXTPDiUmbNAX7piYJZdD7wW1rKGim6hILXK9z3/s+3ikTwVyJOnS1sut/zGbqK4G866
	 ViSxgu52NNc5A2kxrZJNhE17o03oeejSqTw3/kLQiITqE2r4d7GNe1/vEz/8FIFCIz6be
	 db2s4eFbFzDPDQPSoDwTa8w22RUwNWhYi+3XZxKJFzXN0aDmQYb4rmTtB8STu66dXz/6L
	 /++AE40/nB0Njzl8nr8iK3dbhJOdE8JStVkmMVaC6iMudXQ2IKhbo7JMT5S6D3aAFU7k2
	 sD6XA56NJO036qvjgbxG4Iu5c1NkDb6yAMfDnxf6bBCygRZLOIwBl1zKKeo2WR80CQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xeyZ1nRtGFC8dMIzpqY+1bWNE6Kfjm+9E5NFWcJAor0=;
	b=CNnkeOgK7SSR4L2qfZRSk8oR9tXp0zUDA3CWwswMAZnYlAQ34KVMTrvFHUr00aZKnOKL
	 s/z5evpx5hcNj3Y8msXkCSnCCfLR2UiV4v6DJP42THmAfzOj+CjAf+J9xu1LvEc4c3f4d
	 BiF2ZuITFPYGWrYzGQclxEuzjQIonLiFufBSHSrXR5jJnakh5QdYZN4ru/6qJCbBiYpFW
	 te+Dq5ICdVVcJgz997XdLurAZ4qTO6ZKtOcbu+OHHAtqRNoEYaomUp/pNaaEwOK3azmnZ
	 +dKWrXdcOYpI41lxME7h0tYCcBL9vLAMmksvotdkiTtIem5xHcCnk+buP/EotMraUQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=WiStabs1;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48423606A685
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 22:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48423606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=WiStabs1
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so3442850a91.0
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 14:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754818; x=1799359618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xeyZ1nRtGFC8dMIzpqY+1bWNE6Kfjm+9E5NFWcJAor0=;
        b=WiStabs1dQtSTqsiup6aUw+tBdLZHRadFWdZurJ7lHpHwSgXww5eEEn2bWU1GPhk2S
         iMzd1H+6J/jfZ8Px08S5SinVkulQxHN6KwfsTL6QPGmIuHevnY0lsJzKEf+PppYZXcq/
         lTcQXSPVp6tSTeKrxKEPZjJuxRZjRMEmQZC43RlMOwxl1yMHe1Kj+M0HDROOulmI55yL
         vIuFF2WPo3mwcsaV0DLltmys4m3c/BN8oDPivAKKAQwsRwrw9Yw2Qg5e2sdWW3hd8Guv
         tQpm/oefITwgP02gqf0nAf3v7BzDqdlJ8zZRfhsU5e89ep92fU2oleZbeaRqizeZlP8j
         l7/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754818; x=1799359618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xeyZ1nRtGFC8dMIzpqY+1bWNE6Kfjm+9E5NFWcJAor0=;
        b=VVNNfVdZN6pQkBRcaPiXyod3qpmtdHU5NWjk4YATAMb7aW8cRPhbt2S5M1pqo3T8dr
         jhtSnmQ3qiDKVlja7ZP0nQ9L7anDRd5IrsknVevk5bBtdlsPgJ2bHGfU8ZT4V8nGVUaj
         yEQ0ZAqbCvavb9tisqzuWSOprsCFdaRepfrGoO3ih2x44wBB+n5gL+erVNMC1i4M+61h
         DJTGIRngPF8Zmu048rrkQdUw5ZOWrwa+6nw49BOeaorq8uD5GTwu9bfuqhxUKC0gRc+9
         Dodq8QrvVJ5dwHj3lr+j9i/t3JWuYKaex+OrhXSuKjI9o9HWscDTzL3GPTeQWZQnyNWm
         9xhQ==
X-Forwarded-Encrypted: i=1; AL+hErH7Qlq5rMNwqGVsMw517F6lYE2MDpD4NoLCJUELOhYtIGoHXUi7XCSOwMSwHP1nRS0GWKFfWVFThlWskNQbra0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/LuMbrIt9NKOB1ku/uKr+0165vxXqRuL9KiC0K982Rr28PeJL
	YhQAkd3zsRuLDkwJ/1CETfuV2fl4mVBjgaD+0nYosUkdh/GExmVY+B1dxbNskqPZJtOv0i+isvg
	XFNNV7vJYDjU2Qxh7NoiPAb4K71SBcp3GO8k4
X-Gm-Gg: AZFdTZfGGwdURBYrwCwAcn8KzRhYz3lDMBlO7loZX+AiPrjCOiya/OxGhB98sZxXkW/
	KAlb2bg3xRO5T30Bx4RCrOGGhbEINen7Fs2OzhynXOhyrouWBzfCv/D+HMRniHs8EFIWCMwJKus
	pA7LqD1JeJm3SrbPHgpFbaRy4PSInN9uViKOaN1l5pug0OOu+LNMd2yxQ9l2b9f18X5Qd/94CHh
	WH+t/LvkRS+0pKyCP9D/quHUaP0dvvuUX/d/5RqjtI7UhkDeQ44QuNt7vhGwnC5D38qsaIhisBF
	UPAWM0d0vfz/mnAJ9aUhOgQgqZdtXu+fkKFOSp8ANrTunQZtrHrn2XCWl28leLMf461Hhktf3L9
	5cy9H+khc4yNoxptVt0E3wg3vBkudMKAKQU+EZBNl2HMEJw==
X-Received: by 2002:a17:90b:4c0d:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3bbbaed24dcmr24054087a91.8.1798754818429;
        Thu, 31 Dec 2026 14:06:58 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c8beb564sm27164974a91.2.2026.12.31.14.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:06:58 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 4135640115;
	Thu, 31 Dec 2026 15:06:57 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 38089DC08EA; Thu, 31 Dec 2026 15:06:57 -0700 (MST)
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
Subject: [PATCH net v6 00/10] tls: device: don't put offload plaintext on the wire
Date: Thu, 31 Dec 2026 15:03:37 -0700
Message-ID: <20261231220634.2990932-1-rjethwani@purestorage.com>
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
Patches 1-3 make sure that data only reaches the wire encrypted:

  1. Stop plaintext writers in tcp_sendmsg_locked() once TLS device
     offload owns TX. A send() racing with setsockopt(TLS_TX) could
     queue data after the write queue fence. TLS records could then
     join it in an unmarked skb, or its bytes could land inside a TLS
     record whose bounds were already set. tls_sw_fallback() then
     sends part of that record's plaintext unchanged.
  2. Make kTLS software fallback encrypt only marked skbs and clear the
     mark on its output. A second pass at a bond slave then leaves the
     ciphertext alone.
  3. Require the mark for NIC TLS offload so the NIC does not encrypt
     fallback output from an upper device a second time.

Patch 1 relies on commit f9114ce75b59 ("net/tls: don't use the TX
software fallback for RX-only sockets"), already in net.
Before that commit, device-down could make RX-only and software-TX sockets
look like hardware TX sockets to the new check.

Patch 2 depends on patch 1, on commit 7a4b2f431908 ("net: don't
fragment decrypted skbs") and on commit fc6d80eb5044 ("tcp: prevent
collapsing skbs across boundary in rtx queue"), both already in net.
Without them, TLS records can reach the fallback unmarked and leave in
the clear.

Patches 4-10 add the regression tests and the helpers they need, and
patch 6 documents in the README the dedicated port its bond tests
need. The tests use the bond and ipvlan options added to
drivers/net/hw/config.

We found the bond issue by manual inspection. Sashiko raised the
upper-device case during review, and we confirmed it by inspecting the
TX path. Chris Mason's review bots found the setsockopt() race and
reproduced it with a module that makes veth claim TLS offload.
Sashiko pointed out that the racing writer can also take sequence
space inside a TLS record being pushed.

On two mlx5 hosts with TLS 1.2 AES-GCM-128, before the fixes the idle
bond-bounce and ipvlan reroute tests returned mismatched echoes and the
in-flight bond bounce made the peer fail decryption with EBADMSG. All
three passed with the series. Plaintext exposure is inferred from the
code, not a wire capture. On the same hosts, patch 8's race test, which
repeats the race five times per execution, failed in 5 of 5 executions
without the TCP fix and passed all 25 runs with the series. Each
execution requires at least one run where TCP stopped the plaintext
send() on a hardware TX socket. Without the device-down fix, patch 10's
writes after the bounce are refused. PSP and other drivers were checked
by inspection only.

Backport 7a4b2f431908, the device-down fix and patches 1-3 together,
in order. Patch 2 needs fc6d80eb5044, already in all supported stable
trees. Patch 3 relies on patch 2 clearing the mark on fallback output,
so do not split them. From v6.5 through v6.9, tcp_sendmsg_locked()
does not mark the skbs it allocates, so TLS offload data is never
marked and patches 2 and 3 would send it in the clear. Backport commit
a535d5943237 ("net: tls: fix marking packets as decrypted"), or an
equivalent, before patches 1-3 there. The PSP condition in patch 1
goes away before v6.18. Before v6.5, TLS offload data goes through
do_tcp_sendpages() and userspace can pass internal flags, so patch 1
must refuse any tcp_sendmsg_locked() caller once TLS device TX is set
and check MSG_SENDPAGE_DECRYPTED in do_tcp_sendpages() instead. Before
v6.10, check skb->decrypted under CONFIG_TLS_DEVICE. Before v6.5,
the TLS offload helper takes a socket, so patch 3 must check the skb
at its callers.

Changes in v6:
- Patch 1: replace the skb split with refusing plaintext writers once
  TLS device offload owns TX. Splitting skbs kept TLS data out of the
  racing writer's skb, but the writer could still take sequence space
  inside a TLS record being pushed (Sashiko).
- Patch 2: document fc6d80eb5044 as a prerequisite. It is already
  present in supported stable trees, so only 7a4b2f431908 is listed
  in the stable prerequisite trailers.
- Patch 6: bound the wait for a killed link-up helper.
- Patch 8: accept the short send() that patch 1 now returns. The
  client reports the plaintext length on the control socket, and the
  server reads only leading plaintext until it arrives. Require at
  least one run on hardware TX where send() stopped short.
- Add patch 9: run small_buf for 1000 iterations, so a NIC that arms
  its RX rule late still decrypts some records.
- Add patch 10: test RX-only offload sockets, with plaintext and with
  software kTLS TX, across device-down.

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

Rishikesh Jethwani (10):
  tcp: stop plaintext writers once TLS device offload owns TX
  tls: device: keep tls_sw_fallback() from encrypting its own output
  tls: device: don't let the NIC encrypt fallback output again
  selftests: net: py: reap helpers on readiness and exit failures
  selftests: net: py: make the bkg() exit timeout configurable
  selftests: net: test TLS offload across bond link flaps
  selftests: net: test TLS fallback after rerouting through ipvlan
  selftests: net: test TLS_TX racing with a blocked send()
  selftests: net: tls_hw_offload: run small_buf for 1000 echoes
  selftests: net: test RX-only TLS offload across a link flap

 Documentation/networking/tls-offload.rst      |  20 +-
 drivers/net/bonding/bond_main.c               |   4 +-
 .../net/ethernet/chelsio/cxgb4/cxgb4_main.c   |   2 +-
 include/net/tls.h                             |   7 +-
 net/ipv4/tcp.c                                |  22 +
 net/tls/tls_device.c                          |   4 +-
 net/tls/tls_device_fallback.c                 |   6 +
 .../testing/selftests/drivers/net/README.rst  |  13 +
 .../testing/selftests/drivers/net/hw/Makefile |   2 +
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../selftests/drivers/net/hw/tls_hw_offload.c | 628 +++++++++++++-
 .../drivers/net/hw/tls_hw_offload.py          | 783 +++++++++++++++++-
 tools/testing/selftests/net/lib/py/utils.py   | 102 ++-
 13 files changed, 1518 insertions(+), 77 deletions(-)

-- 
2.50.1


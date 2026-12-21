Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812156;
	b=Eg/VE1y7mp7eM6I7a+2H6IwOdltfHzprcs4xNbk8IxwwxdWebMIIDYSp+O1ch72yLlpT
	 xsD/hwSvGK7DQE0C5nsjOlpMCOGgFb4aDFZPbMqwsfbEDVpja/P+dUXQtZ3hpuY5bw332
	 iBCQcuASqI++38GkcuhGVSon5xHWaTDZO/HVPl88LuC+e09H2Jy3/N/7vDv4t3mVWRa8f
	 rzY06tyUzLVWObg5e37YqVtNIeMpOWdUYsaWEuA+TJaYWsKL1sKz5J36xDizu/YKBi9Fm
	 +RTIh0Z+GPJi+0+anmZh7Gk/C++zMO7uzd+5rhyH8cfr/MZ7y4dwhCY0SCCdBy/ZqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b0XJoZu+mxo82sijkfhy8rY16lmHzrSVRyU1B7LBMVg=;
	b=VQ8DLJZzvQA+CFivck1wl/2Vu+hRFcDy/WunXhH452MmeUEPpjfcOBoCtOthKaAcoaGt
	 +12qfjusCi0s4bCYmIbKvDqqHl7k5QXraQzdQuu8MZE/MdlcXnFrMil7cWDNaFZM0AFRP
	 DEMExLSorRhfEbah0AxtMgcH4gMHVjSdu3Gp5H+nXz3Pui2eJQmuy511zbT6JGyfYYA2b
	 nIIHRtmQuJ/awNjsGUwn1/Zr7tvM2Aymd1zrARG+uaTnK6+FT5Z2ZHllCqNRyRMebWCPC
	 cwHupir/fhPWalONKewOSA7FEEEuZb5YGY84BPjvYIfYySG/mqkJ7EtWuQIbYslcOLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGpudBtQ;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0B5606A32F
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 00:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0B5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGpudBtQ
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso8389138c88.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 16:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812155; x=1798416955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b0XJoZu+mxo82sijkfhy8rY16lmHzrSVRyU1B7LBMVg=;
        b=SGpudBtQSGeQ/2aMXEpbPQYdO6x1wyRs084KIQ25F/2TXudAJkrk4nA+22HLdkNpxP
         vaJTiHfK53P/rD9NQyKM4BydBv8SOWc/iXAeXOR3HzjPwORTAoBgYEkJimswia5orJXw
         5R4yWDblNgd+4WsV75KCx89XshJtKyBkVpalOVko9QTkwMPTiYYhuFIu7eTQPPkEdSQ4
         PH4mDdOrsgls5DsTJyLhTa6EH3er+fIcvUooeN2w7Ke3LknJmiND36olQhMgCqz68t0T
         4hd5du/6fzxmbUR3XO573DT99tpszCakVBdnIkrKSB08YtgeZHF3X1/agGMNTPbITaAU
         z5pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812155; x=1798416955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0XJoZu+mxo82sijkfhy8rY16lmHzrSVRyU1B7LBMVg=;
        b=h2QX967+iUZ4o8P1NfR29gkj/D9uv4ezga/NM8NFFw3qaPsALhS0xBcS3cUfMKS/U7
         8HoY/IxhLakIYWWceuTu9G4zC17QfNEqxAEDLr5WNhjClag0Rf0C/QlJk8z3DBI46yAw
         nLqfMtywLy5vUS3IrQ/BqLnfh7InBiVG3DiHVH4R+eaEHovJaYzRdiMweF+st+ZUDHtq
         3VXQufVz13HHMjQWXYGfGIAVUxD0snRKwE+0676ke+zVTiZNAxHd0iWlNryjsRrudXtK
         tWUQUot7cxLQB7ERDVkqDY/yh6YIZb6ANtSduLnxe39lnD+kP/nPunCdXmF7fXKV5mzt
         1Z1g==
X-Forwarded-Encrypted: i=1; AL+hErFZelzIsQoH0j9GA+GEDPu4t4okQnBh3uj0yGqYEeDan5eK2PaBdPANRYUe3tdtSzOwF5oVGOx99zOPEp0ZF+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uG518GuRh0JICW8gbL89CHTA9CgQ/DF2vuj3zjyGyYu7V1VcJkH
	0jT1ZUk1Pi8LsskHb1vuKlMu6SX3w1zn6KOtiMMZEuzYS6XyXc0PBnTE
X-Gm-Gg: AZFdTZcx5+WdEPRmOhiP31OfVtWNk2Ut2CWZ/IofixdPDCMsQuWInIb+DOOuqJBuwwL
	8nz/r5jjVh3yVHSgPvBwLHjIpf54O+T+ZBA/DpgYC6ETjBixYKZXlS38OtefFsyXJWctuFkwyEZ
	q+TbC0cs7+9QSCbHRndW0Xd4RXPu4sikLRbd3XFULARU982Fv89s7UGQD8eQS4pHK1F9TKA2VEH
	sImfcJfpffoTjlUhj+2ldLteHS4FkUi3yA30Wk/L0AdkDl30hzpGsjJ2ZEzEps+TeqjeE1b/IA3
	7IQFJmyhSQguK3kuSKQvqRN9ii+g+G96Ha7N1WloipJSAC6TuWYyugn744p2v9FlTcyqVqrwIQD
	65+lmYJGBw/MTOmzk0JTr/8XjUjTTnxt9OvfS5OhD+/6IUCfaSjw9uNPDa3yxK9g3ZusYmzMgXH
	DqZs31NXBEgtgFIHlfIiQ6yy+961jDShHs0v46Mky234XN+9/iA0S2TxamDIbJrO9zPcaZvFRaK
	5Qxd5qwAK922VLUaeh1E93PG4reqX1yStSlRkF+9v/jCeVtncbdoLxjPa3r34ZXwgRLYOAK3QbP
	HJT5rD9NV5BcA/yYmI+R6RoVItveU6Swzsp2TDh1WWGtbv4/w9hEoA6P/9XWDMdT0X1xAuwd4V1
	KVJODOY0PTT765ZSVomohoOp/o1hlvuEFWnH0cZx3Cg1L5MhCDRPhd+DAL37zWxmuY035oiNdQR
	V4FuSSlzpgUem1fFjA1hv/WXI=
X-Received: by 2002:a05:701a:694a:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1c1498d5903mr5516559c88.1.1797812154598;
        Sun, 20 Dec 2026 16:15:54 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm19239306c88.7.2026.12.20.16.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:15:54 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v2 0/9] sctp: fix abandoned messages, late fragments and partial delivery
Date: Sun, 20 Dec 2026 16:15:42 -0800
Message-ID: <20261221001551.3139473-1-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series fixes six problems in the SCTP data path, found while working
on our userspace SCTP message bridge application, which uses PR-SCTP,
and adds selftests that reproduce each of them on an unmodified kernel.

Sender, PR-SCTP:

 1. A message abandoned after part of it was sent and acked, because its
    lifetime ran out or a message of higher priority pruned it, is never
    skipped: the unsent rest is freed without TSNs and no FORWARD TSN is
    sent, so the receiver waits for it forever and the stream, then the
    association, stalls.
 2. If the chunk a transport is timing for RTT is abandoned, RTT
    measurement stops for good on that transport, and the RTO stays where
    it was, backed off or not.

Receiver:

 3. A fragment of a skipped message can arrive after the FORWARD TSN.
    For an ordered message, the receiver then aborts the association.
    For an unordered I-DATA message, the fragment is merged into the
    next message.  With DATA, fragments that arrived before it are not
    freed either.
 4. With fragment interleave on, messages that waited in the lobby during
    partial delivery are overtaken by the ones the reassembly queue
    releases when it ends.
 5. With SCTP_PARTIAL_DELIVERY_POINT set, partial delivery starts with a
    gap below the message: an ordered message is handed over ahead of
    the one before it, or the stream stalls.
 6. A FORWARD TSN about an earlier message, retransmitted ones included,
    aborts a live partial delivery, losing a reliable message and
    stalling its stream.

Patches 7-9 add the selftests.  7 and 8 add cases to sctp_ifwdtsn.sh for
1 and 2.  9 adds sctp_inject, a scripted peer that sends exact chunk
sequences over AF_PACKET, for 3-6: the orders that trigger them only
come up by chance with a real sender over a lossy link.  Each fix names
the cases that fail without it.

The fixes are independent, except that 6 needs 5: a partial delivery
that 6 no longer aborts could have started with a gap below it, and then
not continue.  They should be backported together.

Testing: on net/main (base below) in a virtme-ng VM with KASAN, lockdep
and kmemleak:
 - each commit built and run on its own against the final selftests:
   every case for a fix fails until that fix and passes from then on,
   apart from a few that check what net/main already gets right, and
   on the tip the sctp_ifwdtsn cases for 1 and 2 pass 10 runs out of 10
   and the sctp_inject ones 5 out of 5;
 - with any one part of a fix taken out (each of the four places 1
   skips the unsent rest from, its SEND_FAILED change and its PRIO
   accounting, each of the three RTT measurement clears in 2, the
   reassembly queue flush, the unordered skip expiry, keeping the
   newest unordered skip and forgetting the skips on a reset in 3, each
   of the three partial delivery checks and the lobby for whole
   messages in 6), only the cases for that part fail;
 - the RTT cases also pass with HZ=250;
 - sctp_ifwdtsn.sh, sctp_inject.sh and sctp_vrf.sh pass;
 - lksctp-tools func_tests pass, v4 and v6;
 - the bridge's own SCTP tests pass; two of them fail on net/main and
   pass from 1 on;
 - no KASAN, lockdep or kmemleak reports.
Patches 1 and 3 were also reproduced with the bridge itself between two
ARM64 boards, on a 6.12 vendor kernel, and fixed there by backports of
earlier versions of them.  Earlier versions of the patches, on 6.12 and
6.18, have also run in stress tests (large messages, PR-SCTP lifetimes,
loss, reordering and duplication from netem) and soaks on two ARM64
boards.
The series adds no warnings to net/sctp with W=1 under gcc, clang and
i386 allmodconfig, or with sparse.

The fixes, selftests and commit messages were written by an LLM coding
agent (Claude) working with me on the message bridge, and several were
also checked by a second review agent.  I also ran several rounds of
sashiko review on v2 locally, as on v1, and fixed what it found, except
for a few Low findings.  I reviewed every line before posting.  1 was
found by a unit test of the bridge, and 2 by running the bridge on an
ARM64 board.  3 was reported by Tim Budding while he was fixing
I-FORWARD-TSN; thanks, Tim:
https://lore.kernel.org/all/20261026052706.187296-1-tim.budding@gmail.com/
4-6 were found by a stress test program the agent wrote to exercise
partial delivery, which the bridge doesn't reach as configured today.
Each commit message says how its bug was found.

Changes in v2, mostly from sashiko's review of v1 (thanks):
 - 1: give the unsent rest of the message one TSN instead of one per
   fragment, which could push the next message past the peer's TSN map,
   and drop the TSN map limit that is no longer needed.  Also do it
   when sent fragments are pruned for a message of higher priority or
   abandoned on retransmission, which could hang the same way, keeping
   the PRIO pruning accounting and the SCTP_SEND_FAILED events; new
   unsent_tail_prio, unsent_tail_t3 and unsent_tail_rtxq cases.
 - 3: with DATA, also free fragments of the skipped message that arrived
   before the FORWARD TSN, in one pass over the reassembly queue per
   FORWARD TSN; new early_ordered_data case.  Say that unordered DATA
   isn't covered.  New unordered_skip_highest and reset_skip cases for
   which skip is remembered.
 - 4: report the messages sctp_clear_pd() moves out of the lobby, so
   the reader is woken for them; put the stray comment back.
 - 6 (5 in v1, now after 5, which it needs): compare the FORWARD TSN
   with the first fragment of the message in partial delivery, not the
   last one handed over, which missed a FORWARD TSN that stopped in
   between.  While partial delivery goes on, send a whole reassembled
   message that the FORWARD TSN releases from the ordering lobby to the
   partial delivery lobby, instead of appending it to the message in
   partial delivery.  New fwdtsn_reaches_pd_start, fwdtsn_names_pd_only
   and pd_lobby_reaped cases.
 - 7, 8: the SEND_FAILED check compares with the number of fragments
   sent, and the unsent_tail_prio cases check the PRIO statistics; fix
   comments and headers.  7 also gets the new cases for 1 and 3.
 - 9: end the association with an ABORT, so a passing case doesn't
   leave it and its namespace for minutes; check that the receiver holds
   no data at the end, and that I-DATA partial delivery aborts name
   stream 1; make the late unordered fragments ones a sender could send,
   after another message; new unordered_skip_remembered case.
 - rebased on net/main.
v1: https://lore.kernel.org/all/20261213211121.1036527-1-austin.linux@gmail.com/

Austin Schuh (9):
  sctp: send a FORWARD TSN for the unsent rest of an abandoned message
  sctp: restart RTT measurement when the timed chunk is abandoned
  sctp: drop late fragments of skipped messages
  sctp: deliver the lobby first when partial delivery ends
  sctp: only start partial delivery when the message can finish
  sctp: only abort the partial delivery a FORWARD TSN skips
  selftests: net: sctp: test an expired message that was only partly
    sent
  selftests: net: sctp: test RTT measurement after the timed chunk is
    abandoned
  selftests: net: sctp: feed the receiver exact chunk sequences

 include/net/sctp/stream_interleave.h        |   1 +
 include/net/sctp/structs.h                  |   5 +
 include/net/sctp/ulpqueue.h                 |  10 +-
 net/sctp/chunk.c                            |   3 +-
 net/sctp/outqueue.c                         |  75 +-
 net/sctp/sm_statefuns.c                     |   6 +
 net/sctp/stream.c                           |  17 +-
 net/sctp/stream_interleave.c                |  80 +-
 net/sctp/ulpqueue.c                         | 149 +++-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/config          |   1 +
 tools/testing/selftests/net/sctp_ifwdtsn.c  | 595 ++++++++++++--
 tools/testing/selftests/net/sctp_ifwdtsn.sh | 161 +++-
 tools/testing/selftests/net/sctp_inject.c   | 834 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_inject.sh  | 253 ++++++
 16 files changed, 2106 insertions(+), 87 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_inject.c
 create mode 100755 tools/testing/selftests/net/sctp_inject.sh


base-commit: f9586e5537ad77b981cc3d4647fe3de68c49c69c
-- 
2.47.3


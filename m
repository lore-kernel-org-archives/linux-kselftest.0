Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126553;
	b=AsZfqVS/OpB167B3Ot8bN9sJdHKRaDF32ovkyEwipcibDUVo+PPELjkJMp6MM3MZqBwi
	 H4JTnD5vIXB68SXHQ2vCRY61YzzX3roUHwNktFi0DmBQv+AgPxhmDl1iZJrE9hOHPzQCd
	 p9pagKkJbuztkW4q4uKl9gJYPGuVsnL0tvFI8gNqRNipwLSlEfUxGFSy8kID3y7CLn0/s
	 NAz1DR8caCuCfikbb1IXe6DdVNlMZ4RFUb4GdjdEUHIhz4SdYU/fTPrvTwa0Pfikx72Em
	 iFtbvpEvSOFHEQhvR3ecvSV5eOWJBjRnhTwsu2RRGvhy1JXW1A5MSMMvn/pLCysZeKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vifg+QaksFcXcz6N6T5W0ifGyr2dPOrdE6gm0MxNktc=;
	b=cQiqsXhJ8YkOz2aN+YsghPSJfL4cvIUeMhpBdw+C7fJqd5w8UcunJm0sBKTPez3vtIEo
	 tCjj3VHltuKb2SR2XhHFVaGzXoHGNoP1itCGG9dLYUcHRIbWBbHA3fr5kqV99uvxuUSLF
	 9KTfiZKWjr1InBRYrPkdtHJQZlBSnKQO6TPGSg+NmZCJgQ9lVO/HXniEzf9sjhovx5PLl
	 Yriq8gkBXLDmJLGp1CMtg+zgr5FoRoyrYbZG85B0fwqBrs0bLeaC2/mBfsv9Cg4EMS84U
	 X4UdMC3IHaXw+ZV+M3BLEwpu9dz2Uz++TUTDP2/305axloZjxVASut6r/24k6rI4c7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NV/58sLi";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1742606A31D
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 01:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1742606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NV/58sLi
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-389b2887035so2317207eec.1
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 17:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126552; x=1797731352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vifg+QaksFcXcz6N6T5W0ifGyr2dPOrdE6gm0MxNktc=;
        b=NV/58sLixbBoRM6wddXUJ6k8UigQbuvi+xqcKiCFM7osazesXD/o7kOPQZO1pTrFZi
         32+xZBlQkuy71FKuZDGC3529WwMiMSmd8hFEiOf+2jVO+6ZNFppt69Z5AlyoImFj6VbH
         rOtE9R7hZKnmT/uNZ1s/oR+o5HeLX+9VvtBY1KaI9BTLfM671yhxLSyY+5GmDXc6n+D+
         +2pdRTIroaM78v/0C+j7SAT7sD9WB+YlSqE2OsBcOPzNVkn3PXv0Pt4WOSx+h6EneJQc
         AIagMN1Cr/UDHQVEibhv7IxTexFweY9OUhg5rGGOpu+tWh5o2dKxfG15fRBgdT65jIzo
         5yPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126552; x=1797731352;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vifg+QaksFcXcz6N6T5W0ifGyr2dPOrdE6gm0MxNktc=;
        b=E+IyNv5fPWvm49O3Xi1gRub8y3iT2lPripcADJcJ1G+4Y9ivCi0dSp/luJrhd4EoRX
         krVQde6da2X+z/0ya6FtNcq0hhxJ65RP0Hx+68SsRooKZVICqwKTFo6YmEK+5I941tuk
         J0Crx25dDNGOTlF8vKGgXYRL7Xny8SJDVLuztLJE0LETyX+9VvUufdcnJ6A2kQPbMaiB
         NEfag8m5v8CiSu1n/BksUGJxBE5I+MiXJe4LGFKNL/SJdQ+LmIu8Go1ojTMv6KtIwuZh
         1aG6lNHrCxQTKEI4D5jAy6jXvPFWrLOsiERJQpoW4xAyJ0w5AEZRro/lrcMLvhZCm1zV
         tS6A==
X-Forwarded-Encrypted: i=1; AL+hErEUXbhIJ8+OEW6iC8DDor/sjDSUND+5+hHT/DzRNMB1w3dpgKuxkGvZFM6PGcdvgpTK5u1gXAGdpZOnobx57xo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjceTgyx0ppa3feQXe51alYRJGZKDmyUs8UlEIVTNJyCWDXeLh
	Wttk7jKOsxQ0TIYhUxwtQ7FOuOxHiPkfnchKnYqYrV4nUePJZ0sXK5F/
X-Gm-Gg: AZFdTZe85wYy8C5H/ZCLLkolrBRSIIXNgD/Ykk/0DMvWrHlTSpm6WcdMzwM3KEChtM5
	Dnlyjl6kl4M3cveanka3A1zkjwtgj+BTBpRgCozqWFGHedxummyxNbba8nYnD7F7owmuJwlP6lu
	p2MUvvLT9FVFdFRxWyjs+0JF+Oo94ciUCrC/5sh8HKTYvKToDv6VvQeGzvwuB4QOlaXENUIIAMO
	vzJv/SSVF+Q/XUzQGy7WRL6NjkdURu/bWsXnbMp+UThzs5Lt6WlLBSzYvmgFfFiLh6IzX9xcO3D
	8TRR4GfeXuCagbz5nSGAN9sjM5ho3y9sSspEoJrJepQJZXL+gE1BP/AGuYk4yg2L65UMTp5c2vl
	fWQB6nhRPa47ihj0H7Y2jD6lSKti6Is8yCP1JYDFoZLdhWr/1A/76kkAQHWbirifxad+VzRLQ2T
	t4howCNngcDDxg307IJrH+N37LrE7TCqPP52OClzpH8spqImOGT3Wyta30BekFUFotpczr0Xd5Z
	0CODygraGKDPa8ZzFd/hywrOaEtwZxhaflJErlBsEOp4oZ+i8jDfoUAfJHhdnfqU7UqPU3MAtJF
	UGG30POiySJ8We0Wlr9LTgTxkzYveytpKmGD1gdYdRMe9MdPOAFSjh6rSqSUAcYZ4dEyzoHk4Tu
	Z+V6zyvePVklcyrq6i0V5sWA=
X-Received: by 2002:a05:7300:2215:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-389fc98155amr2589361eec.31.1797126551670;
        Sat, 12 Dec 2026 17:49:11 -0800 (PST)
Received: from DELL.taile6251f.ts.net ([61.39.199.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d1csm13270784eec.1.2026.12.12.17.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:49:11 -0800 (PST)
From: Beomseok Kim <dilddream31@gmail.com>
To: mic@digikod.net,
	edumazet@kernel.org
Cc: Beomseok Kim <dilddream31@gmail.com>,
	Matthieu Buffet <matthieu@buffet.re>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v1 0/2] landlock: Fix UDP autobind check/use race
Date: Sun, 13 Dec 2026 10:48:08 +0900
Message-ID: <20261213014811.637568-1-dilddream31@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the Landlock UDP autobind check/use race fix I previously sent to
security@; as agreed there, I'm posting it on the list.

Landlock predicts a UDP socket's implicit bind(0) from its socket_sendmsg
and socket_connect hooks by reading inet_num, but that prediction is not
atomic with the autobind: a task sharing the socket can clear an unpinned
local port with connect(AF_UNSPEC) between the check and the bind, so the
send path then autobinds a fresh ephemeral port with no Landlock check.
inet_splice_eof() autobinds without going through socket_sendmsg at all.

Patch 1 adds a socket_autobind LSM hook, called from inet_autobind() under
the socket lock immediately before ->get_port(), and moves Landlock's
check there: it is then atomic with the bind and covers every autobind
path (sendmsg, connect to a remote peer, and splice) in one place.
inet_autobind()'s callers propagate the hook's error (e.g. -EACCES).
Patch 2 adds a regression test that fails without patch 1.

One point I'd leave to your judgement: inet_splice_eof() returns void (as
does the whole ->splice_eof chain), so on the splice path a denied
autobind is still enforced -- the port is never bound -- but the error
cannot be surfaced to userspace.  Returning it would mean turning that
chain into an int return, which seemed out of scope for this fix.

Based on mainline commit c7e6e95444f8.  Built and tested locally; the
selftest passes with the patch applied.

Beomseok Kim (2):
  landlock: Add socket_autobind LSM hook to fix UDP autobind race
  selftests/landlock: Add UDP autobind race regression test

 include/linux/lsm_hook_defs.h               |   1 +
 include/linux/security.h                    |   6 +
 net/ipv4/af_inet.c                          |  38 +++-
 security/landlock/net.c                     |  62 +++----
 security/security.c                         |  15 ++
 tools/testing/selftests/landlock/net_test.c | 195 ++++++++++++++++++++
 6 files changed, 268 insertions(+), 49 deletions(-)

Cc: Matthieu Buffet <matthieu@buffet.re>
Cc: Günther Noack <gnoack@google.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: James Morris <jmorris@namei.org>
Cc: Serge E. Hallyn <serge@hallyn.com>
Cc: David S. Miller <davem@davemloft.net>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
-- 
2.56.1


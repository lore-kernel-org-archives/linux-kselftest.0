Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841713;
	b=YyLeRv4q/W6BEvV/jWZvF7geofZyzcqzfoeNHjSCcYWDZkA8iSF62529oZKcoELMUHQa
	 3AgKlMofaZPnbmX6wCcwPxnFLxmPlnVwZX1zigsu6TJfAUW/7KQ33HAn2gnRB1zCyAtbI
	 Xh2QViTcOLSSQiEnZh/tmKYEm961do0aArU+9TKrU0hGo7ETVGqvKaMPgfV/X2+C2ijJQ
	 3cZvOeWgdzmiuIh5kmPOWmjtG8314FTRs3XxUj3KZ/dZ340utSXKleLuXpbB5gnDWhQTk
	 T95sonV7SVcmE0WNtUrs62CADt3GZeP2SSrcx0M2k4b+b/EFtGTqI99/h5hAmeNmI5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q5uKFOn/vAgVxWYzc8ZDKI/NviMnbgp6maTN+GW6PwE=;
	b=N3itjqkqZ8qpeWmyeA+yiw16wH+D1eDOZqROjsEIT7g1nqr8HVf5psVenOI8rPNHiuvT
	 SvheuxcxeCB56vxF/pItHQKtm2GVZiD2ge6M8S+q8jXmzJXSsymM+BPs1k5qzU556YwdA
	 d91gEDkeXwKcOIn1poR0KyGT/ixmqBphxcMZ9kAcOMUAUa9+h12gnt05nfkAAogQ4EJV2
	 E/9J1IBBq5LOnDhcVKwHVK36WBvYQE38pFfnYhyiFWaaXny7DtDKt9JSerQOnXacW6lji
	 hGJHdnlbu70kR6L3GeEFyBweuO/KG0RU4UToRQueb8HnjcjFTJoiqojIHk0ZT9oNsrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCvxY26H;
	arc=none smtp.remote-ip=209.85.215.194
Received: from mail-pg1-f194.google.com (mail-pg1-f194.google.com [209.85.215.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6AC606A338
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 08:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA6AC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCvxY26H
Received: by mail-pg1-f194.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso1400037a12.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 00:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797841712; x=1798446512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q5uKFOn/vAgVxWYzc8ZDKI/NviMnbgp6maTN+GW6PwE=;
        b=cCvxY26HVt3r9u+c2+SFgj4A84nulNZhQ5MYxVxKfdshddXO2PS8tVkJpo93YuDNGJ
         MBp6RFNzBSNPLngl1H3/xI8pI9M5StaZpTIUPD2Q2WCzmJMPPXL0jb/NnEOwvyze5ULt
         3y3oQT++2p9NEW+Pzd8m+VDQh/LDMnj2M2QC81BUFlezYUXFM40h9IVKWiNmGPLPlM6X
         x4Ue952zNPJQoW23xQgIEVo4yI/VmCB+wBsdE+3T5LqoevWBwHNc5rAbd2yfFJWHM3xL
         Gubh2WZasBZk8rxXfc7Sr2fmedCtaoG4ktM8qK+0OZwhhLKQ0u0G215lL3kjKJQ1ZG7r
         +/dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841712; x=1798446512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5uKFOn/vAgVxWYzc8ZDKI/NviMnbgp6maTN+GW6PwE=;
        b=hJErG56sJZcP1l5JUlx+wF9fqE9SvaYoXiIIB99vUWpELtOXvhnGqHZG1osZ1ar4F8
         fmjIK5jMuQ6kW4suFdgSo09HYop2o7hfJtCutHtiHVxVWlt3+yVQE3alye25wpUeve6o
         RUNSJGv7pKRXFXQbr9knKOgV2BEoCK0uYVA4i6eeQkKVVTLNKhELMBDtEm6m/bCicWvY
         jtoU6C1vA++bR8G1MPXIfAH7qHwRiaE24S/+nQo+TWMaEGDa5k32PdQV/2o0XF/3zVzW
         FHQSfb9lobFxRMML/HpButsVB43+qkgcirMU03cgZOItNRzC0l+5SnUg6jOlUphf5cf0
         PPnA==
X-Forwarded-Encrypted: i=1; AL+hErGHq9z7SgPvdiA4qPcrRMoUZ37PSD3rRmWRb52sX55k6Kpi6W7sago+KCIZC851orpn8+k+bq1G8amC9u8zWcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZk4xMhXmL6eBLrKo6yvP3T63RF/oBkyb/fpg1BkkMcx04nh7Y
	ib6oy+jX+Swx3/VygGNwiWceaR+SXZ40K2haCBDGcfJqFAzllKwnu2Fr
X-Gm-Gg: AZFdTZcMW57cS0uVYF2+MXP5oyJzCRYnoEpguVitPJIGzKlNpVBDXBpakTNemb67VtB
	LAd+EBUrNOx5g9QUinopMigIA6LTrS0MEh1n9BOI2xLI3OfYtQn0zwm89/hcqy5bH34/eDEIvUi
	FU2jEPuefK379xIDBGKnOS1SLQVqSM2ckPsW5NngpCb4inVr9z4pFkee0cjBsQbX6H5BnCKE8Ol
	tw/r6pkctu4XxaC6+GPOxi98qufYWTDP0HR+pH+WXXAnEJeuLu2hhOjXY0Dzzwo8x0N4NEIBbrP
	eO0m1Htuy2UDzeaER38eb/f9HvUTMtV9n62zF5bY1z6BufCH1+IJyxrr17Iak1wxF9Ld6fujJ4w
	0pi90IJ7jq5ESbUf9KGA4QnR7LLYK4iBgxVDCAYA1WqP7P7l96jum5eSUtLxnjj9QXm3ZsJj/D3
	4sWNFgZsD/sKFipcjU6+G+oAJz0Vw+6ty8uj60z/ZYzXGGr0OQZap7MhCpN6rTqBBmI6Al8i9xg
	W6QJ7ktdjn3vm3U7dcJyCRyUg4SytYpInb9fBub1pcVbXN1IJvjMgrEotiPoFAgYcuIqYGeP/kP
	O2PYMvFDlhVOk3gaNyOcVDNpa1JZa8tTHvfOnvqa/6T0j+jgXhum15h1UVY1ryujS5TRekMOjJP
	wOLKftoFtQDUGl337dITol3kf49JrlBixTA==
X-Received: by 2002:a05:6a20:10cc:b0:42e:c250:c957 with SMTP id adf61e73a8af0-42ec250ce9fmr1721381637.24.1797841711912;
        Mon, 21 Dec 2026 00:28:31 -0800 (PST)
Received: from kyz ([2409:8a00:1853:6640:54ec:ab2e:5394:1b76])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5104599a12.11.2026.12.21.00.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:28:31 -0800 (PST)
From: Yunzhi Ke <trueringeni@gmail.com>
To: Andrea Mayer <andrea.mayer@uniroma2.it>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yunzhi Ke <1578597627@qq.com>
Subject: [PATCH net v2 0/2] ipv6: sr: enforce RFC 8754 Last Entry and Segments Left checks
Date: Mon, 21 Dec 2026 16:28:15 +0800
Message-ID: <20261221082818.221-1-trueringeni@gmail.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

From: Yunzhi Ke <1578597627@qq.com>

This is v2 of the SRv6 HMAC receiver-validation series. Following the
review of Andrea Mayer, the destination-address check that was 2/2 in v1
has been split out and is not part of this series; it changes behaviour
for configurations that work today (encap.red/l2encap.red with HMAC and
NEXT-C-SID with HMAC) and needs a separate discussion and compatibility
work.

1/2 ipv6: sr: enforce RFC 8754 Last Entry and Segments Left checks

RFC 8754, section 4.3.1.1, S09-S11 requires an SRv6 segment endpoint to
reject an SRH whose Last Entry exceeds (Hdr Ext Len / 2) - 1 or whose
Segments Left is greater than Last Entry + 1. ipv6_srh_rcv() only
verifies Segments Left against Hdr Ext Len / 2, so a validly signed SRH
with Segments Left outside the signed segment list is forwarded to an
address taken from the SRH TLV area.

2/2 selftests: net: add SRv6 HMAC validation test

A new self-contained test (iproute2 + Python 3 standard library only,
no tcpdump, no third-party modules) covers the following five cases in
a tx -- rx -- dst topology:

  1. kernel encap + HMAC is delivered;
  2. kernel encap.red + HMAC is delivered;
  3. an SRH without HMAC is dropped when seg6_require_hmac=1;
  4. a signed SRH with Segments Left > Last Entry + 1 is dropped, with
     Ip6InHdrErrors incremented and an ICMPv6 Parameter Problem
     (Type 4, Code 0, Pointer 43) returned instead of forwarding the
     packet to the address after the segment list;
  5. an SRH with Last Entry > (Hdr Ext Len / 2) - 1 and no HMAC TLV
     (seg6_require_hmac=0) is dropped with the same ICMPv6 Parameter
     Problem.

The malformed SRHs are built with hmac/hashlib/struct and sent through
AF_PACKET sockets; ICMPv6 and forwarded packets are captured with
AF_PACKET sockets in the tx and dst namespaces; Ip6InHdrErrors is read
from /proc/net/snmp6. Namespaces and interfaces use a per-run random
suffix and are removed on exit.

Changes since v1:

- Split out the seg6_hmac_validate_skb() destination-address check; it is
  not part of v2 and will be discussed separately, since it breaks
  encap.red/l2encap.red + HMAC and NEXT-C-SID + HMAC deployments that
  work today.
- Move max_last_entry above accept_seg6 to keep reverse xmas tree order.
- Replace the RFC section-only comment with a comment that says what is
  checked.
- Drop the unnecessary (u8 *) cast; segments_left is __u8.
- Commit message now describes the user-visible behaviour: the packet is
  dropped, Ip6InHdrErrors is incremented and an ICMPv6 Parameter Problem
  (Code 0) pointing at Segments Left is sent to the source.
- Commit message now explains how the issue was found (AI-assisted audit
  plus human review and testing), how it was tested, and that
  reproducing it does not require a modified kernel.
- Remove the Assisted-by: trailer; AI assistance is described in a
  normal paragraph in the commit message instead.
- Add 2/2: a selftest covering the fixed case and the existing HMAC
  behaviour, including encap and encap.red.
- Cc the complete get_maintainer.pl list, keeping Stefano Salsano
  explicitly.

Testing on v7.4-rc7 (KASAN config):

- New selftest on the unpatched kernel: tests 1-3 pass, test 4 fails
  (fwd=3, icmp=0, hdrerrors=0: the malformed signed SRH is forwarded),
  test 5 fails (icmp=0, hdrerrors=0).
- New selftest with 1/2 applied: all 5 tests pass (test 4: fwd=0,
  icmp=3, hdrerrors=3; test 5: icmp=3, hdrerrors=3).
- All existing srv6_*.sh selftests pass with 1/2 applied.
- CONFIG_IPV6_SEG6_HMAC=n: net/ipv6/exthdrs.o builds without warnings.
- checkpatch.pl --strict: 0 errors, 0 warnings.


Yunzhi Ke (2):
  ipv6: sr: enforce RFC 8754 Last Entry and Segments Left checks
  selftests: net: add SRv6 HMAC validation test

 net/ipv6/exthdrs.c                            |  14 +
 tools/testing/selftests/net/Makefile          |   1 +
 tools/testing/selftests/net/srv6_hmac_test.sh | 288 ++++++++++++++++++
 3 files changed, 303 insertions(+)
 create mode 100755 tools/testing/selftests/net/srv6_hmac_test.sh


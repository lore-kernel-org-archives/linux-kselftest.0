Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708998;
	b=ZVZUucSlOoK4NXBdrYimgntQmYdOlXjyAgIPOLgGXN5rhv5yO6N3pqv7hyV3jYzVaKeI
	 ZZQEmt7uDAf0B1kK51urSbPL6y/KUXB3B/Z4kXyFNvbkBh2Pn3miWcgiSTEWrhXC8HypL
	 tYfLsonnlYx1nNGOYG7MP+CewPTt0ecLs7VwLtRWcyFm6zRDMOjUJ+ttpbsho8NjytnUd
	 dgLjrN8enSVH0E5Ee31XdX1+r37dUCod9mFOPrefMzEfAbNMa7seg/48qHperxBmI4jBZ
	 bWsMWBb+W8YdKC+J1Ehbm4yOXahf10G2F/b25DDEVx9Z2NUSqRIMTq+l08QvXg0u+6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708998;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=IZ5RA3AxSqIbGMUiJKwKcN/uEYH1LlaWFyXUl65EU2w=;
	b=MVkUdP6AZ0puuRTzHjDoku5AlUpX0AO/WWzv2t/u8+heREAXajGAgRuCAygnmKdMHc41
	 o0/mfqEQQ7eSBrMkSyxpPXI/7odaS7LZWudUdZILa5a+o/wLoz7SUlxc6GeMTNfaJxa0l
	 DVieY3kPOsyZLly/g3RZJShOj0PUFDLL7GbVJo8NkieYQ99yYeeON96kNXCCw9L85iWn0
	 VdibUOHrzsI8H3A0ZEbD1f21TIhDvLEvlvwKJCoG75+zvCFkv4ho15VPx4BAsdg3QWr7Q
	 D30DKmWleVamxeWHmc8uDHjFxYkt0AhLdsvXO5Nql/IQH7dII1h7xZbhwvphnt9oCTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b="mgHn/R47";
	arc=none smtp.remote-ip=220.197.31.9
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E55606A68A;
	Thu, 31 Dec 2026 09:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E55606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=mgHn/R47
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=IZ
	5RA3AxSqIbGMUiJKwKcN/uEYH1LlaWFyXUl65EU2w=; b=mgHn/R47hgtZlYDo30
	YVWXGEdlhY1N+M8NQxcsESU1dwAY1ddUQ4S5PW2HrJQA63FSDieDGe4enNJLbBbX
	eOd711Fhqis+m+L/XqxPhmcZNjPI33kuDKyj32KyTEOi2V0vR/c9bLDgnkhfEA8f
	+g4s5MUfpufSQb9lr2JIFfqzs=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSkvCgD3X_rcHjZrqXUEFQ--.175S2;
	Thu, 31 Dec 2026 17:22:36 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: netdev@vger.kernel.org,
	netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	shuah@kernel.org,
	sd@queasysnail.net,
	horms@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xiaolinkui@kylinos.cn
Subject: Re: [PATCH net v3 3/3] selftests: net: add VLAN over macsec MTU test
Date: Thu, 31 Dec 2026 17:22:35 +0800
Message-Id: <20261231092235.3158118-1-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179854006754.2435140.11264301793693879198@kernel.org>
References: <20261225095644.186852-4-xiaolinkui@126.com> <179854006754.2435140.11264301793693879198@kernel.org>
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
X-CM-TRANSID:PSkvCgD3X_rcHjZrqXUEFQ--.175S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAw43CF18AF45JFy5CF1DAwb_yoW5Ar4Upa
	yUGFyUKwsrGFyxCr4kXr18CFWIyr4kArWrJ3Z8Ka4UG3Z8CFySkFWaga1YgFy7Crsav34j
	qw4DtFyDAw4UCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEMa0NUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBqBwn-Ws2HtzCnAAA3v

Thanks for the review. All the issues are legitimate and are addressed
in v4. Note that the series is restructured there: 1/3 squashes the
limit and propagation fixes, 2/3 is a new fix for the legacy ioctl
creation path, and 3/3 is the selftest, now with five cases.

> [Medium] vlan_macsec_mtu.sh can exit 0 (PASS) without completing any
> test case when macsec0 is missing or its MTU cannot be read.

Fixed. create_stack() now returns $RET, and every case that does
arithmetic on mtu_get output calls log_test() and returns when
create_stack() fails, so the arithmetic is never reached with a missing
device and the failure is merged into EXIT_STATUS. Verified by making
macsec creation fail on purpose: the script now reports FAIL and exits
1 instead of silently passing.

> [Low] The propagation tests do not exercise one of the two changes
> made by commit "vlan: fix MTU propagation over macsec".

Added mtu_shrink_small(): lower0 shrinks 1500 -> 1496, macsec0 becomes
1464 and vlan10 must drop from 1464 to 1460. The old
"vlandev->mtu <= dev->mtu" condition skips this update, so the case
fails on a kernel that only converts the clamp target in
vlan_dev_work() but not the scheduling condition.

> [Low] mtu_limit_no_wrap() accepts a failed MTU lookup as a valid MTU
> of 0.

Fixed, the check now uses mtu_is vlan20 0, which compares strings, so
an empty lookup result fails instead of passing as 0.

> [Low] The prerequisite probe in setup_prepare() can turn a regression
> in the feature under test into a SKIP.

Fixed, the probe VLAN is now created on probe0 (the dummy device)
instead of on the macsec device, so 8021q support is probed
independently of the stacking under test. A broken VLAN-over-macsec
creation now fails in create_stack() with check_err instead of being
reported as missing support.

> [Low] The manual-change check in mtu_limit_no_wrap() does not
> establish what its comment and log message claim.

Added a rejection check for MTU 1 in addition to 9000. MTU 1 pins the
limit at 0: it would be accepted both by a wrapped limit and by a
limit that forgot the VLAN_HLEN reduction.

> [Low] unchecked setup_ns() return misreports skip in setup_prepare()

Fixed, it is now "setup_ns NS || exit $?".

> [Pre-existing, Medium] MTU propagation from the lower device to
> macsec underflows when the lower MTU goes below the macsec overhead.

Agreed, this is a real bug in macsec_change_mtu() and macsec_notify().
I will send a separate macsec series that saturates both subtractions
at 0, with a test for a lower MTU below the overhead, Cc-ing Sabrina.

> [Pre-existing, Medium] the legacy ioctl VLAN creation path still
> ignores the macsec VLAN MTU limit.

Fixed in v4 by the new patch "vlan: use vlan_max_mtu() in the legacy
ioctl creation path", which makes register_vlan_device() assign
vlan_max_mtu(real_dev).

The series has been marked changes-requested in my reply to 1/3.


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242675;
	b=q8cOWgGsVdC7yyz2FMqwA+tD1IaAKl/pu0PISH7YVlzVNRFeykWvxqNfOLdmH52ik1Z7
	 tFim0CAVJXDoEtev06Eh8eL5PundxHX3N8jZ8I6Lm8dEaryGU/vCUvKi3Dfx75fiiiEw5
	 9raDlWbQAnoRDCsLqKkzoyZbOqkivUPh/bIAl5vSFPpoZhTO98xVBOohIdVataaIdgP9j
	 hYgD7Yas+6dWvKp+/+F7E2RAdPKN6sihXkn7U50KiuyunG2E+nCYL79EqiQai6OKYg+B6
	 7u5NCEgvJDOtXFhVMY3yzxYeA78+HJN6/X00AVxDg6KM2D3v7y6KgHDFMxlVppH3udw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242675;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=duIIur90ZP5JsX7QSAZrg2g7zaggsNQFPhpi0Yz5Q+U=;
	b=CWtGnLvsj3d008b0bIg65LO13tLJ4QHYL+HweHUVpbJuEuOCngp/cUaN0VGc4uw6i/Nm
	 HJF4qbdRWR/dl7GskeY3nyhpUd7zIbAtYhcnXhZK/onTL37Ry53x14HHN4xvMPJkmpXWn
	 0aV0SdL4TExunUv76AjSVyNGAKc+U06rEed6PPTaufLsi5kPGdMHZHfaC4LxbmWA7tuej
	 XQ6Dxd/3e93eVRC/1atLcd2CFlU2+n/NgDE5YUDFIPvE2LnmtiMhyyvis/NJI8+m/OKTg
	 wkO/+wQTsAVlci1vgM5kUcJePlZZZKJtc2VDg49w2muiwPuvGdJRrqOH7jy+BuwVk8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=TbaYhgec;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA740606A31D;
	Mon, 14 Dec 2026 10:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA740606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=TbaYhgec
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=du
	IIur90ZP5JsX7QSAZrg2g7zaggsNQFPhpi0Yz5Q+U=; b=TbaYhgect1DdYU5kTC
	zuhVpiO7g7VI6HxucX5ZMJNKvug0klrX1NdZ2P7aTyM3OdfpX/wS55C71AsUlfpu
	iiO+RwIOrv8/yZssl6taCGl5MEvjWXZuHZUVON3qXswpK3+R5bJRUwxz74OwoYIh
	3qo51+z+ASV3V0AnIVbCpdB4w=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3N+MAvx9rSPoAFQ--.53871S3;
	Mon, 14 Dec 2026 18:03:48 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	shuah@kernel.org,
	sd@queasysnail.net,
	netdev@vger.kernel.org,
	horms@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 2/2] selftests: net: add VLAN over macsec MTU test
Date: Mon, 14 Dec 2026 18:03:42 +0800
Message-Id: <20261214100342.2290836-2-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179690193419.3148.11564663219429742321@kernel.org>
References: <20261207082050.1768398-3-xiaolinkui@126.com> <179690193419.3148.11564663219429742321@kernel.org>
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
X-CM-TRANSID:_____wD3N+MAvx9rSPoAFQ--.53871S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww45uF45Ww13uryrtFyrJFb_yoW8tF1xpF
	W5tF13GFZ5GrWrZ34xAr18Ca48Za1xAr43Jw1Dt34DCa15WFyIyrW7tF13WasFywn3W34U
	JFZxW397GF4DZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR2Q6JUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlASTamsfvwSVygAA35

Hi,

Thanks for the review. All four issues are legitimate and are addressed
in v2. Per-issue responses below.

> [Medium] the other two limit computations do not saturate, and the
> test does not cover the wrap through ip link set / ip link add

Confirmed. v2 adds a vlan_max_mtu() helper in net/8021q/vlan.h that
saturates the subtraction at 0 and uses it in all four sites, including
vlan_dev_change_mtu() and vlan_newlink(). This is split into a separate
patch with the same Fixes: tag (18d3df3eab23), since the wrapping lines
come from that commit. The selftest gains a mtu_limit_no_wrap case: with
macsec0 at MTU 2, "ip link set vlan10 mtu 9000" must be rejected and a
VLAN created without IFLA_MTU must get MTU 0. Both checks fail on an
unpatched kernel.

> [Medium] sleep 0.5 does not synchronize with the deferred VLAN work

Confirmed. macsec_notify() updates macsec0 synchronously, so the
busywait returns on its first poll and the negative assertion could
race the work and falsely pass on a broken kernel. v2 removes the sleep
and synchronizes with the deferred work explicitly: after macsec0 drops
to 2 it clamps an independent dummy+VLAN pair (lower1 1500 -> 1400,
vlan30 -> 1400) enqueued after vlan10, and busywaits for vlan30 to reach
1400. The global netdev_work list is processed in enqueue order, so once
that later clamp is observed vlan10's work has already run; the test
then checks vlan10 is unchanged. On an unpatched kernel vlan10 was
clamped to 2, so the check fails deterministically.

> [Low] the commit message misdescribes the unpatched mtu_shrink result

Confirmed. Without the fix netif_set_mtu(vlan10, 1368) is rejected by
vlan_dev_change_mtu() with -ERANGE (limit 1364) and the error is
ignored, so vlan10 stays at 1464; only the sub-VLAN_HLEN case ends up
at the macsec MTU. The v2 fix and selftest commit messages describe
this consistently.

> [Low] setup steps are not checked

Confirmed. v2 adds check_err on the setup ip commands and on the
busywaits. mtu_shrink now derives the expected clamp target from the
intended macsec MTU (1400 - overhead) and busywaits for macsec0 to
reach it first, so a failed shrink can no longer alias vlan10's initial
MTU and pass trivially.


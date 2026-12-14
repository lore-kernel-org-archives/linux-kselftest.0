Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242692;
	b=h2l4JGsUIuZUoG5lcVw0mjwl5nJtd/ObCr+QP4JkocKNfG1scnnV6zo0S1LQhT1n08TZ
	 YLJ3niMTKHgQiiok3E/ABC620Ok5SzocmswLc2DDnL4ukdmdwthkwq+LDwfu+37Hv3tZT
	 fVm4l6cSLUG3O3RgPBec9FjME/77evqI5VoikYseQ6RXto+/Zlpe8XVmAM50It1v4+WCz
	 ZF6j+1CpKWyiitnx7i+NKYw97UN01H6Vs4bTXTrRjRlbwAM+7spf+660SVpVif3LeFtF5
	 /plvhOXfnfBXRTnTgnWki8a6exRM1Outcb8MKFMy8Jmk4HQPaljVNAf9AhjHIw0ROxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242692;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ZSD/XE4DjGY1paZf3ZQ1y25Ya4QZbNDvFyMn8h+PrK4=;
	b=DNVO2ZqEbUkG51zLn2fLVjtbjJR9W0TWUCCxa2bDpSk21Pr8L4aMo1g+2YF7EH1lTvC0
	 VKBie9RoyKXbo/KGpw2y0QCj75wnvmIIo8IepoegrpRon5s9pnpyk9WZ2uH0OO9xAMXzH
	 jcBhhVcn6/LvblbKNkVPdu1f87Cb9ALQvX0ZTKqfPqiIvd1Vm8El18tlaEWIJ+B6H6rQJ
	 L99dQaFqP6U25y0ofp3ytES4Ru//tJy9oXdna+sypMTjDayt8u3tsDhoKxoN5TwKjz1pd
	 RpdnHkqxRlVNJPpXwDFvOsNGrvGlamvr/y3DVzfavN8MIkcuM9pzX7qI39IriCvaowA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=VckEJ1NE;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6449F606A31D;
	Mon, 14 Dec 2026 10:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6449F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=VckEJ1NE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ZS
	D/XE4DjGY1paZf3ZQ1y25Ya4QZbNDvFyMn8h+PrK4=; b=VckEJ1NEUsSmsy+XqW
	2B4TulXjht7ZzN9oMlcB6dr67v2Y6r8KQ4bq1nWF/jbnle4a846R7MqX1OWxvcjY
	J2mgfPygFaG0l7fQle84DSwhjWCynm2PjrsOWhFs3ArHluy6j7CXkyMiYUSdVfym
	bQLAnt+42txMoJ6vMapSX9Xkw=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXn8wYvx9r6MS0Ew--.17660S2;
	Mon, 14 Dec 2026 18:04:08 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: willemb@google.com,
	shuah@kernel.org,
	sd@queasysnail.net,
	netdev@vger.kernel.org,
	horms@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xiaolinkui@kylinos.cn
Subject: [PATCH net v2 0/3] vlan: fix MTU propagation over macsec
Date: Mon, 14 Dec 2026 18:04:03 +0800
Message-Id: <20261214100406.2291385-1-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDXn8wYvx9r6MS0Ew--.17660S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFWUKFyxWFW7ZF1Dtw4DCFg_yoW5ZFW3pa
	yDta45KFs5tF93KrnrCa18Jr1rXF4kCw48tw1Iq398ua45ZFyF9ayfK39rCw1UWr9av343
	A3sFv3WkGr4DAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UYiiDUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBqBiYb2sfvxgvCQAA3y

From: Linkui Xiao <xiaolinkui@kylinos.cn>

A VLAN over macsec can use at most real_dev->mtu - VLAN_HLEN bytes,
because macsec cannot offload the VLAN header. Creation and manual MTU
changes enforce this limit, but the automatic shrink propagation does
not: it clamps to the raw lower-device MTU, which vlan_dev_change_mtu()
then rejects with -ERANGE. The error is dropped and the VLAN device
keeps an MTU the lower device can no longer carry, blackholing
full-size packets. The limit subtraction also wraps around when the
macsec MTU is at or below VLAN_HLEN, since macsec allows such MTUs.

Patch 1 adds a vlan_max_mtu() helper and saturates the subtraction in
the creation and manual-change paths. Patch 2 fixes both propagation
paths to use the helper. Patch 3 adds a selftest covering the clamp,
the sub-VLAN_HLEN boundary, the wrap, and the clamp-to-zero behavior
over non-macsec lower devices.

v1: https://lore.kernel.org/netdev/20261207082050.1768398-1-xiaolinkui@126.com/

Changes since v1 (addressing both Sashiko AI review emails, for the fix
and for the selftest):
 - New vlan_max_mtu() helper in vlan.h, used by all four sites that
   compute the VLAN MTU limit (fix review issues 1 and 4, selftest
   review issue 1).
 - Saturate the VLAN_HLEN subtraction in vlan_dev_change_mtu() and
   vlan_newlink() too, fixing the unsigned wrap when the macsec MTU is
   at or below VLAN_HLEN; split into its own patch (fix issue 1,
   selftest issue 1).
 - Limit the zero-MTU clamp skip to netif_reduces_vlan_mtu() lower
   devices, so other devices reaching MTU 0 still clamp as before;
   update the VLAN_WORK_MTU comment (fix issue 2).
 - Drop the extra netdev_warn() on netif_set_mtu() failure; it already
   reports errors via net_err_ratelimited() (fix issue 3).
 - selftest: add mtu_limit_no_wrap and mtu_shrink_to_zero cases
   (selftest issue 1); replace the fixed sleep with a deterministic
   FIFO work barrier (clamp a later-enqueued dummy+VLAN pair and wait
   for it) so the unchanged-MTU check cannot race the deferred work
   (selftest issue 2); check setup steps with check_err
   and derive the expected clamp target from the intended macsec MTU
   (selftest issue 4). The commit messages describe the unpatched
   mtu_shrink result as the -ERANGE rejection that leaves vlan10 at its
   old MTU (selftest issue 3).

Testing: net/8021q builds with no new warnings; vlan.c carries one
pre-existing -Wformat-truncation warning (line 235) unrelated to this
series. Tested in a VMware VM (x86_64) on v7.4-rc6: with only the
selftest applied, the three bug-detecting cases fail and
mtu_shrink_to_zero passes; with the full series applied all four
cases pass.

Linkui Xiao (3):
  vlan: saturate VLAN_HLEN subtraction in the MTU limit
  vlan: fix MTU propagation over macsec
  selftests: net: add VLAN over macsec MTU test

 net/8021q/vlan.c                               |   7 +-
 net/8021q/vlan.h                               |  12 +-
 net/8021q/vlan_dev.c                           |  14 +-
 net/8021q/vlan_netlink.c                       |   3 +-
 tools/testing/selftests/net/Makefile           |   1 +
 tools/testing/selftests/net/vlan_macsec_mtu.sh | 199 +++++++++++++++++++++++++
 6 files changed, 225 insertions(+), 11 deletions(-)
 create mode 100755 tools/testing/selftests/net/vlan_macsec_mtu.sh

-- 
2.25.1


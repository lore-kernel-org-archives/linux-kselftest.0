Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631715;
	b=EEt/2AUoEqkNxm3lxUGQEC6ShsI93DvJBKhhE/5kNzzuQjo2ipwzxkUfJOGrMluSlpZA
	 YpZiknyWVEq91H+/Eo9qXL2DkWgN+kEWr5c4f0wgTDnQClcQ4LTUqGYRM4frVuGX6TQXH
	 p+REK2kURJ7d1MYdeEsem7QlOewSSIe/9YQEYGDjs/cAUwAk4GOyqQNzt5JSPkDZR/nYo
	 rJAQh8IfWdB6YeXQeKDm2SXUbZKyyA3oTdKmznU5YTWbK/lEdziYL3D6GkOMKWJEJ0xy7
	 VMMO8wZYdi8cWaLLIUgf/zCUJV5SqHkrXbnxImR19x0UWzqqqgDn/dR+6fLB85a0Gcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631715;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8doKzhF+/VxlQ+rrpUggg02gGkVi+FhdXJ4nd9iboag=;
	b=ZgInMm1C3PmHk/EJSd3dbtQwPy6z4D0dWo9/fXjjFxnnKa+2I6D9rCC0EYBsIyPO9RE9
	 OomZlCDlIdaUVOB2Y0vc81BVknxzeaeIyJ+9WnmBHF5ZhDTOsGf567KryLoS09tadW2fI
	 s0D8WhuRI+Qf7PZZyhsxR9RdhsB55Q1sLX2khNN62L0NYA/4YmKq92oBtCOaBn4DI4uP5
	 jT1VB8sK58TwDH9KGj7J7JwX9YGRfQUHNXTXDOUaRdf1ia5X/XZbo5UML0HyG0R2u0LMe
	 klVCfJPJnZ1zrMtc9lmuVxe4G56bCH4U+1BjXmvW4tdl7TdiqbuVQEJrzspE3s03CSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=dM9KUDzW;
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F793606A322;
	Mon,  7 Dec 2026 08:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F793606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=dM9KUDzW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=8d
	oKzhF+/VxlQ+rrpUggg02gGkVi+FhdXJ4nd9iboag=; b=dM9KUDzWLcBnA9c4jt
	VNP2uFcch8wQb+m6gOopcqj96+qH+WP1QgX2xhrTm3Jx6MM5gk8usiKZ5nTi7m2N
	Vh486+zsDLrKUwGv0gfUidy01sMlz2XlSiDdbuJsbv6QuXyAdS/E6BzawajskgU7
	UODfk2X0EiCgzo6cS5BErwonA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3f6xjbBZr8Q2FEA--.51195S2;
	Mon, 07 Dec 2026 16:20:53 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linkui Xiao <xiaolinkui@kylinos.cn>
Subject: [PATCH net 0/2] vlan: fix MTU propagation over macsec
Date: Mon,  7 Dec 2026 16:20:48 +0800
Message-Id: <20261207082050.1768398-1-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wD3f6xjbBZr8Q2FEA--.51195S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF4xCrWrAF15Wr4UtFyrWFg_yoW8GFy7pa
	yDtay5tF4kKFyfKF1Ikw48KF1rZF4kJw4rtFyaqa45A34rXF9avrW7K3W7GryUGF93Xw45
	u397WFn5WF4DCFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UYzuZUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBqAWUa2sWbGXCIQAA3F

From: Linkui Xiao <xiaolinkui@kylinos.cn>

A VLAN over macsec can use at most real_dev->mtu - VLAN_HLEN bytes,
because macsec cannot offload the VLAN header. Creation and manual
MTU changes enforce this limit, but the automatic shrink propagation
does not: it clamps to the raw lower-device MTU, which
vlan_dev_change_mtu() then rejects with -ERANGE. The error is dropped
and the VLAN device keeps an MTU the lower device can no longer carry,
blackholing full-size packets.

Patch 1 computes the effective limit in both propagation paths,
saturates the subtraction at 0 to avoid an unsigned wrap-around when
the lower MTU is below VLAN_HLEN, skips the clamp in that case, and
warns instead of silently dropping netif_set_mtu() errors.

Patch 2 adds a selftest for the clamp and the sub-VLAN_HLEN boundary.
Both cases fail on an unpatched kernel and pass with the fix.

The fix and its test are sent together to net so the test is not red
on net-next before the fix lands there.

Linkui Xiao (2):
  vlan: fix MTU propagation over macsec
  selftests: net: add VLAN over macsec MTU test

 net/8021q/vlan.c                              |  10 +-
 net/8021q/vlan_dev.c                          |  17 ++-
 tools/testing/selftests/net/Makefile          |   1 +
 .../testing/selftests/net/vlan_macsec_mtu.sh  | 113 ++++++++++++++++++
 4 files changed, 137 insertions(+), 4 deletions(-)
 create mode 100755 tools/testing/selftests/net/vlan_macsec_mtu.sh

-- 
2.25.1


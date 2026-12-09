Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812700;
	b=yLHaixKmcat2qmGyuarf/CUeRq8hEKq/jwe8hfUD5Wb1wkyhp5ydViOGds4qD68kEWhJ
	 0jv29PQR8WTEbKxDjiEBojuKM4CqlYIhigdsZH9PKFtDofADXbuVADO61I2RgrMMhgi3z
	 SriJy00sYFIWkZAODD43lIKzb7UU05KIUsG6tEO8rpwPbFByPrkO09zD0kpVCsqGgjbQI
	 GRKLnddXcPEnQjZFjkpk/G/J6aIRHwri+lRaYNaihR3OibtYaGmpi2f9OHeqAuHjdcMGN
	 2YKsKIhzwX+WvseKgLAiDL3c5Tb0YiKlkBsvlVFXSnrndpNaogBbGeCTeiNYPXh91PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812700;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=VjPslHvzFvJtdc7jkg/6yejVAulWS89zvxVzZDCtSvg=;
	b=ptBr/JaDgzoxJcxOIjzL7X68xb0kqVOhhPDzPp4YGoT7QaFpcO5L3dxO6NZDpqlUlg0I
	 1AvQkyJj1hfo5y+l6EeCTSRaCoX2UeLC7U2RXGOCLEpPvzj8CKl+R+va+ddLFz/V8hVgp
	 PJniV3k4mfFIwnSVrFIstitvCAlJj9mFchQVQ0ahGk7Zvr/1akz6CvJUaMPgf+/TpSxsz
	 ukxyTfDFmj8C39gA//RhYcTsjX2YxbJn68MeR5LQfE0vckQnm3NxZiCEkwb+Gie6e9acg
	 9OIRkzckpy3XC15uU1V6LJqScXBD/yB4qLtj2T8qAGQ8CLzW5R56Uh6KCBSLMuAGNdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=HCez9YmR;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AB9606A699;
	Wed,  9 Dec 2026 10:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83AB9606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=HCez9YmR
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jksk95fRWzKnxM;
	Wed, 09 Dec 2026 11:38:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796812689;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=VjPslHvzFvJtdc7jkg/6yejVAulWS89zvxVzZDCtSvg=;
	b=HCez9YmRTDOhkUsvdjG43du4PTz1FexQCDJdQbEXrC1gwi7eP8mQX/hVpOniqhNr9WoF4g
	/eKrsxyluDPGgPet47tjyBSUYra/926fY0sQTFqk0EReGtlXg4qxKhbEAPuI6e5C7vSgWZ
	syQmQcKFwny3TNbF3S7s/2Yb6hZhAreN8JLG3uuyezEzCLt0nR3ZVkK0EV7onjzNfYFNz7
	EnXpv8L7wRRIP7cpJY+uLutqDJPp6lPr7IqEc6vaD7bstzzTqbu3P5IT0jLASzuhYnrXCI
	AHRF5CZm5tKLdTjnly1QtrUk76xKlLvMXhZCikE251BtACbBKgbSa4e9Uth2CA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: [PATCH ipsec v4 0/2] xfrm: advance the route generation when policies are removed
Date: Wed,  9 Dec 2026 11:37:51 +0100
Message-ID: <cover.1796810617.git.ralf@mandelbit.com>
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
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jksk95fRWzKnxM

Hi,

Deleting, flushing or expiring an xfrm policy does not advance the IPv4
and IPv6 route generations, so a socket that cached a plain route while
an allow policy matched its flow keeps sending in plaintext after that
policy is removed, although a policy requiring IPsec now matches.

This was triggered at runtime in a VM test setup (not observed in
production): a connected UDP socket keeps sending unencrypted datagrams
after the allow policy that exempted its flow is deleted, deleted by
index or expires, and keeps sending after a flush with the output
default set to block. Patch 2 adds that reproducer as a selftest, which
fails in all these cases without patch 1, for both IPv4 and IPv6.

Thanks,

Ralf Lici
Mandelbit Srl

---
Changes since v3 https://lore.kernel.org/netdev/cover.1796200887.git.ralf@mandelbit.com/
- Mention in 1/2 that an IPv6 socket can still send through a route
  cached under the removed policy until the deferred bump runs, also
  for a hard XFRM_MSG_POLEXPIRE. (Nicolas)
- Add Nicolas's Reviewed-by to 2/2.

Changes since v2 https://lore.kernel.org/netdev/cover.1795797791.git.ralf@mandelbit.com/
- Leave the IPv6 route generation bump in xfrm_policy_delete, which also
  runs from the policy timer in softirq context, to a work item, which
  coalesces the expiries into one FIB walk. (Sashiko, Nicolas)
- Order the policy unlink before the IPv4 bump. (Sashiko)
- Drop Nicolas's Reviewed-by on 1/2, since the delete path changed.
- selftest: pass nodad for IPv6 only and give the expiring policy a
  longer lifetime. (Nicolas)
- selftest: fail rather than skip when a policy is rejected or the first
  datagram fails, and wait for the deferred invalidation after an
  expiry. (Sashiko)

Changes since v1 https://lore.kernel.org/netdev/20261126111516.317545-1-ralf@mandelbit.com/
- Add a selftest. (Nicolas)
- Cc ipsec@lists.linux.dev.

Ralf Lici (2):
  xfrm: advance the route generation when policies are removed
  selftests: net: add a test for xfrm policy removal

 include/net/netns/xfrm.h                      |   1 +
 net/xfrm/xfrm_policy.c                        |  58 ++++-
 tools/testing/selftests/net/Makefile          |   1 +
 tools/testing/selftests/net/config            |   1 +
 .../selftests/net/xfrm_policy_removal.sh      | 236 ++++++++++++++++++
 5 files changed, 287 insertions(+), 10 deletions(-)
 create mode 100755 tools/testing/selftests/net/xfrm_policy_removal.sh


base-commit: 818dce1fc13f225e576aa5b7f78538a3575f7ceb
-- 
2.56.1


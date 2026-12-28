Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468051;
	b=XP769ON6duqprM+OV0jnOo1jJfvW0HFEkNqBl1MxFSUPhnOtb9lNifKNHL3sCFd8+W01
	 qmbn00lmBwjhj2yOol4x9ZbRgCT2Kf81h/pJRk9VfO9CSWNkiHm1UD1KhvNbqoi3EETaB
	 BW+8niRmsHknlsu4lmkukHmOmZRzooaPfum5fCYaDNUICaXymir6TeQZB17dgaGtF3r3O
	 YJf1Iu2GqZgJ3o3GjjFq2UHy1eEODzbZJyLSIKGF0HG+0/peHFTA1C1v+Wz9ceHlXEYz3
	 s4ANMq5H7tOQTtNKqFREPa1C2byIIF4Xak8k+ykYFlZ5QsH44uLSs4OOLBPjthQE4Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468051;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XRuF4zHKmpJEw6ug1s4wwtAS1t9+FRWSpon28YKosEE=;
	b=b6SArApN/xTXD4SoaORGvrLHly+NER/uUO6DuIUJjcKN0eAxcxAdtmShHQtXlz5tSXVH
	 0cfv1qZRjLOuarCSPkq9UD4ij6xC8sZzXNJ7DHSzLxZvPkJNhGaas1CDl0lNzAPM9tC6Z
	 106ylbOWJBp48WLv7rIJtlsUp+vh2k0m7Zc+CE+n1LTjsTM6qcWfRHvK7aMzeYuEHiq7R
	 2iXBH/XHFFX/piaSczhsv4QUbkIibm0IW99WEy5F6Rn+G/9JnRi279PRAYenMdFfQ+NrI
	 QLVnjItzdKozadNkRvJLKtsoSzuutnLfyXkJAjxb0MqY7M7rbDT5YoMPcmkaHpHsegg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="i/PlKt1I";
	arc=none smtp.remote-ip=162.62.58.69
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47906606A31F;
	Mon, 28 Dec 2026 14:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47906606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=i/PlKt1I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798468038;
	bh=XRuF4zHKmpJEw6ug1s4wwtAS1t9+FRWSpon28YKosEE=;
	h=From:To:Cc:Subject:Date;
	b=i/PlKt1IMgyGqsWHalWHgTs9fao729oIboF4cE1CIWmrlZ8BOhevi1uh449DUXLEl
	 IKes+drsKH5+YfmxVfymnqTOmjkZNYjtiNpmBaycSkNi3H0b84gG3p+8IDzrnp6ZJr
	 I+ZGVKA2lewO1G/puC0iXfOR1vk1K2W7dwFYz/rY=
Received: from [192.168.3.119] ([2406:280:1003:cdea::a7f])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 6CDA5429; Mon, 28 Dec 2026 22:27:13 +0800
X-QQ-mid: xmsmtpt1798468033tks89dafk
Message-ID: <tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com>
X-QQ-XMAILINFO: NC4p7XQIBeahj20eDlMuPPPY6ASg80fMMeVDf9HXud24Q1c3qqBeb/P0tLHiMI
	 AJ/gCeWTsA3sAAnC/AnC8BwN7NuUlQWfPq0Csfy5pP8TrQsh3c1YqDD9aMMkLIy6I6IuEWas4DEC
	 dIdDJXwoFrHDNBQcfR+T3R25qEGwOycO+SXweVvCvTqgBNMz2DOJ6DULQbx0vaEOMhJNn50I4NZt
	 I92P8nC6SDL4IQS1YNVKjDxw5eVNEsPLIdyOnSj/5jpAAmqgl4K3xz0kDB7wHUA/SZorI22IQONE
	 FTvGCYM1MP5jyZp+pMMw7MMekUUjSaMLtfZViA7eS3XYelp14UJnQRFeLHHKPWHoPCNMd4Gh+na6
	 Jzn+M0p+SipSriUIMTq+bGaPyTrHapjP2aiCHWaKufdF8GqhE/LWiqJ4HLP/fKfUXWit1rzf6kbb
	 WdHYot25fLLoZCCC0iZykKDg1ZuD6ERA6EyWveF2IFh9H+caHoV/BJqLQrP/4yYdw7MH+4BdasbD
	 b/kOnEQaD7IeIgkEgExoc8e1Z79Wn6daRWI9Fq/Hscnf1YbKbGA35VnDEtyafSvtbKpDZOTvYhGG
	 aIgMdq1qH8jDTP9tf2XuBGri2azN5kav2oiYX+C8yEnMZg7sEdj6AdrdXd+LkesB33uhHVwk04BT
	 XFO1e2WcorvtKVFLjGXa14OUnM5z/5eMUvuu812koIUxfCPlNXTVThw86tEE0T1+8HIVRBQnpMtx
	 38C8fqTV1/j+3DGun81olc861ogvpGFM5HtWqYXhGBz70OtAmV0rD7lHgnO6ApHJGm6ox/NSf5KT
	 ViZuJWHGD6GRsBzfSshIUxClScC/PrDVORlAKBDIMfmqFDQzmdV1s30AV+UomF/yUgWtOx2POZY3
	 58vN8peiGb9VyjgAKczvzkcEVe+WcBtSAljFzwJAk+dxH4z/LnLYWeGKBXTdX94nCEzEfliCkfJ6
	 9FjTI+FfBvd3Gp9O+BvJUw60ExpilMKy26dCFJcYqi4AOhfoop0aQJVdoMyzyEAQWXYvfiMJH1Zc
	 7dN9RAuDPq4IGzM+fIcjuCZK4UQyz1zkX7RG/Kx5zUJNDk2F8wxHEcQqUq25FCZCDodyIKauqnyu
	 FWJN99w8HFQUL9GbrW3x2qwcrjOLJ8unX9Zcp3DHY8pws0Yow=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-USESPAMBG: true
From: Hao Chen <pikaball@foxmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>,
	Hao Chen <pikaball@foxmail.com>
Subject: [PATCH net v3 0/2] net/sched: sch_qfq: handle reentrant qlen_notify in qfq_dequeue()
Date: Mon, 28 Dec 2026 22:27:13 +0800
X-OQ-MSGID: <20261228142713.bfdb78f3-0-pikaball@foxmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

This series fixes state-desynchronization bugs in sch_qfq's
qfq_dequeue() caused by synchronous reentrant qfq_qlen_notify() during
child peek operations (both in qfq_peek_skb() and in agg_dequeue()'s
qdisc_peek_len() for nested qfq), and adds tdc regression tests covering
all three crash paths.

Changes in v3:
- Move qdisc_qlen_dec(sch) after agg_dequeue() so a nested qfq does not
  transiently hit q.qlen == 0 during agg_dequeue()'s qdisc_peek_len()
  while still holding a dequeued packet (Victor Nogueira).
- Update agg->budget and q->V before qdisc_peek_len() in agg_dequeue()
  and guard list_move_tail() with cl_is_active() (Sashiko review on
  v1/v2).
- Add tdc regression test 7e33 covering the nested-qfq agg_dequeue()
  path, assert peer backlog / drop preconditions in setup across
  7e31-7e33 (Sashiko review on v2), and omit Victor's v2 Reviewed-by on
  2/2 due to the test updates.
- Use real name for Author and Signed-off-by (Jakub Kicinski).

Link: https://lore.kernel.org/r/tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com [v2]

Changes in v2:
- Add DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) before returning NULL when
  qfq_choose_next_agg() returns NULL (Victor Nogueira).
- Add tdc regression tests (7e31 and 7e32) in qfq.json (Victor
  Nogueira).

Link: https://lore.kernel.org/r/tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com [v1]

Hao Chen (2):
  net/sched: sch_qfq: handle reentrant qlen_notify in qfq_dequeue()
  selftests: tc-testing: add qfq reentrant qlen_notify tests

 net/sched/sch_qfq.c                           |  57 +++++----
 .../tc-testing/tc-tests/qdiscs/qfq.json       | 118 ++++++++++++++++++
 2 files changed, 151 insertions(+), 24 deletions(-)

-- 
2.98.0


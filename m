Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555431;
	b=5eARuGWXqaUHo2JZVgzbOmdeUhTbIUfRsmjxHO+5O6+HhCkZ82D5YuuCqmuRspSlhJRw
	 zN9hvseu/lU1VR5OTr/hiFeQe41nNrUnWMbmdMAZxAxVdbszV2HA+oJVn4BlPsTG8mtqr
	 UMbZ0ZuArvz2AjU/9q/mhxpiIpCPMqLIELcmBp+pkiTMKePskAShnOtVmmo7ALG2aWt8o
	 aMfeltePiLN/QM9yt9zWpr5CK/Xnfeim4Hl5hygJnYzN5Pg67l2VtqT9Cv+iCK73WdXq0
	 a9CWmarKI4mZBT3UaUb6REHcOKZer/UgnABLFamKAXBLYXEm38QxTEuvsyJCNhWbg8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555431;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eC0DataF9oSWpz7bJKfS2gpAzH+eXHoCpqe2dNFnlwQ=;
	b=cx6hJCxFYRYWeNU/ge/nfFfUb5OGsJZOAiCUpmzqchi7TFKYmh+rYvV+vXVcMH/j48x+
	 7OYDPPqHNLsORjwxCEyqYaV3g5Mp+VnjsWIqKbkds1kYUOgrH0dwqSi7B1W/yFLtWjRaY
	 VdXyqkaQO4zfwH5pTFOmoHBXwCdooH6vXFJc+4OQT6Pb1c61kcDiYTFqmE8E5O+f3iIlw
	 2a0+rFfQDwjTglkHwfOuDR6IUsMh72JAjEDZL41vDgqFJ2WTYBxhuLxJj3FEE7b3XEDgJ
	 8kMSx1D8RqH9d1zgL1/3sUmmGrTSUBhGUHShCu3XDUMSXqlzCPIyWussLvJd5x3nriQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=TKygyCYU;
	arc=none smtp.remote-ip=162.62.58.69
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDAE606A31F;
	Tue, 29 Dec 2026 14:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=TKygyCYU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798555417;
	bh=eC0DataF9oSWpz7bJKfS2gpAzH+eXHoCpqe2dNFnlwQ=;
	h=From:To:Cc:Subject:Date;
	b=TKygyCYUPn3qzHZnjCWCebO83QWd0W4Bgi35dCiTXOqq3/lEQ/VTzctQuPECpHIAU
	 U8a52F8QI4QxrG2C1WPxyOrwKBjuYwxhxMgKq3rHJvRNVlg5Sre1Aqz5CEgWMmf3af
	 qEXHn7umZ+O7dXzb05MITAgZxhwl6O3DCISWBOsg=
Received: from [192.168.3.119] ([2406:280:1003:cdea::a7f])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id AE11F649; Tue, 29 Dec 2026 22:43:33 +0800
X-QQ-mid: xmsmtpt1798555413tmelf4fqe
Message-ID: <tencent_C04E4758648883DD6AED07A946AC726B350A@qq.com>
X-QQ-XMAILINFO: N7h1OCCDntujjvYbp+xSb8clRiCI+CpDQU9+oldisWSn6UHvnw5lBIaxglbQZH
	 tjPvx0p4tStr4vxQHk7VnhU8tLv6kHGHUvlWHTDQpkQ5C9Uzc9yMoyRL+hsI6ewPRLgIo+nH7qlh
	 IaeBxx2LP32kygwET6dEWsqN3MHpmcyEZBvcGk79B/TM1NMC5oN0KWLbU/K8bOVhWodiMPxmokPh
	 one1mTaIp4jsYobgbWUNbEzVtBVGDdjY7zoYwumlmBsXJeGIAGSMbp5+hcPH86caeT+tYhI2QQ0x
	 8Zt+8B2wYjZ1Y9mjoW4k1/bJZGcZFh2+1U1a8WU1+wH/85Z9Lv6G9HhUyZ3ZbWYda2oEOQqd5K2D
	 cpIF5yUYkQjd3rj9YDkPGTQAUFeWFKBVbNm5KqCEyaVR+1r2yTKZpQw3z8HPwjNY0crNW3tkrQQC
	 EC2BguNKv2fkKwpIaZVWlO2qYzF5wZtC9TMfwv8wdiaBaG+AGn2Xs6BVpzkBCQhcMEziITclVuk/
	 EAA/4dHUUECWfXSFHPaZKUot8I0Pvu04eHkv+Bf4Y0XbxqLk8HmVGO55kvHP4wOCZlQLbialN8Ga
	 382HzPv4GtUE6mGBH+XeuKSxpgfuE7btWhLPvhmL4m/ctQuDqhUEbO01VQKAuMDSpVUrQXWV3bLL
	 00ybqPIT+rfuPGOTzwLHl1hUgz/axeU3ghz8boEhNUjch0np0fHVciWiPRF5A5I/tTZeEmu+dXVS
	 CDQewpTJMgfiWIkNclaxwBwcFhV2SHJ1KL0z4379nACMASGzxWEs3pp3wUOerSFf7LgjtvFzGGL2
	 qLkOxA+crIzkqR/gGaswMzets7UXZe/Jn5Co/7cvE90N+2FjBtkXHPMh9MLM4JCxBERCDVv7Cfmd
	 HHkBN4zb5FPRf33y+u5qmO2nqC+w+gswKpgJbmzS8b9yo7cpgU1B476LZEqdhK4P44EX7lzuwyiy
	 ZsJUOlDtsr6IUjmNiAy731UcOeQ+ZISafv+XtbKDKbADtPZTa3sqBlJM+RWgJpjFLUTnsMQt60xr
	 8fDkXsyM0ajW50y0yqD8Nb1EkY3QKwyKxOJf/BehF44mmaOkef8QE2rwHE9B1nO6ewqiHaNHwRol
	 ctmFW7DoKFocBwGn2AtXxpBOcMGF0FjZWuQflhlnNQt5xgZ9jxXbRfUy45jq/lYjd4BXNq/SGe5K
	 hs78u4wH0ZQX/cY1LjV/VZLpmU
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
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
Subject: [PATCH net v4 0/2] net/sched: sch_qfq: handle reentrant qlen_notify in qfq_dequeue()
Date: Tue, 29 Dec 2026 22:43:33 +0800
X-OQ-MSGID: <20261229144333.e35d2328-0-pikaball@foxmail.com>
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

Changes in v4:
- Drop the non-crash agg->budget and q->V accounting reorder from
  agg_dequeue() so it can be handled separately after merge, and remove
  the redundant cl_is_active() check in agg_dequeue() (Victor Nogueira).
- Carry Victor Nogueira's Reviewed-by tag on patch 2/2.

Link: https://lore.kernel.org/r/tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com [v3]

Changes in v3:
- Move qdisc_qlen_dec(sch) after agg_dequeue() so a nested qfq does not
  transiently reach q.qlen == 0 during agg_dequeue()'s qdisc_peek_len()
  while still holding a dequeued packet (Victor Nogueira).
- Add tdc case 7e33 in patch 2/2 covering the nested-qfq agg_dequeue()
  scenario and assert setup preconditions across 7e31-7e33.
- Use real name for Author and Signed-off-by (Jakub Kicinski).

Link: https://lore.kernel.org/r/tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com [v2]

Changes in v2:
- Add DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) before returning NULL when
  qfq_choose_next_agg() returns NULL (Victor Nogueira).
- Add tdc regression tests (7e31, 7e32) in patch 2/2 (Victor Nogueira).

Link: https://lore.kernel.org/r/tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com [v1]

Hao Chen (2):
  net/sched: sch_qfq: handle reentrant qlen_notify in qfq_dequeue()
  selftests: tc-testing: add qfq reentrant qlen_notify tests

 net/sched/sch_qfq.c                           |  29 +++--
 .../tc-testing/tc-tests/qdiscs/qfq.json       | 118 ++++++++++++++++++
 2 files changed, 137 insertions(+), 10 deletions(-)

-- 
2.98.0


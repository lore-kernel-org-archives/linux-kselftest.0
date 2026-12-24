Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119191;
	b=WPmsNkgSnqa6Inu7zqHt7jhZeSq88c0cjuf+8uMoUCl/jvIPAq+/dPy/F4K5tSkPU8CH
	 2BGuX4w0hY0lcMoUS2d4TOtg2a2V22KXtpZrrljGqIoLoIXBHr9clYPRkXno6wtkSE6kN
	 HAmULL1JoygKhE48zZfv8UUAzdBDQ0WzVqmOWZaxUU+X5rh0iEp3TERayCuq2m8Rq3HGM
	 8pELdvY71KFv39fGf1dZXkkDjnFrGy+uDkOpGV43yttMlSOTxtY+GrpGS/5P4fPSbV0Uq
	 UTxxFaAR0fU+KeKVzfAscVnPOZpTDWdf1ze4s2Xl73ZnxiG6Dn39LojEAzvNHQjsN/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119191;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lowSYUPmmUhSexvGEASpEZC+xMcywPO4Fr1LzXYcOoo=;
	b=yNr3yR2S2qkr++kSDbpMgwa3uES0h1bO551kIaXQQ95GFW2/GogWJM3CO+40J8MsmhYu
	 bjGMTG1Gfqk0QfTcVaulS2uOAbhL3Ea+XV//mKb7VJn6i4PT3otekZguPbIxsf80OeCzs
	 yvtQrsaWCjPFXjm1WinBCBY64ndQ//AISAwjMej/N/3R9vxVS10Nhmry/x16I+jlia2GR
	 QEn+TnaIT+muQssicvAxJsRh8pFN6zDNqdgyIVI7OISMJzQxCWb9Fql/UbyxCWz7jKRIw
	 Q3CxUZcHEBzMQUvMb0UMt9bqXCJu/yNMDA8xRarQ8/3Yx5KQgYrGDE+/SKImN7YSG/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=R6QxMDoY;
	arc=none smtp.remote-ip=203.205.221.249
Received: from out203-205-221-249.mail.qq.com (out203-205-221-249.mail.qq.com [203.205.221.249])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2619D606A31A;
	Thu, 24 Dec 2026 13:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2619D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=R6QxMDoY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798119181;
	bh=lowSYUPmmUhSexvGEASpEZC+xMcywPO4Fr1LzXYcOoo=;
	h=From:To:Cc:Subject:Date;
	b=R6QxMDoYDfn8VnjhYeAr7SOPKrBp3QXJ3n1T8MiHBJW71LFDPtUMsCCqNojqeoCBA
	 BnF6btQ+WDKwHFGmB5O+XN5NAQydZpDJQZy3seBU/2a2hHoWxvVNo8IsKJOO3QAuvv
	 dQ+L1pICc31l7FQWsSOX+rfA9EQ+1g3reetFVl0s=
Received: from [192.168.3.119] ([2406:280:1003:cdea::a7f])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 838A48E5; Thu, 24 Dec 2026 21:32:56 +0800
X-QQ-mid: xmsmtpt1798119176t8o5ohpsb
Message-ID: <tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com>
X-QQ-XMAILINFO: OENQTaaEDcdML6UTWDdhioi5p9Ci1dHGz1HN3kC7Rl2fEdniEsFtaqf4aDqSJ/
	 qDZ3j0sTzCqsWInhyrORTO/mErCrZ93a7lWM+c+bZI5dHXhDQa/Kc5UzY02iIyAq8V7v8A5cCVXi
	 5e2kxzM617whWZszrxHnyowmyVzNinDfvqr+q6xYua57oaIVJv8s4lZgDdo3Rwky6X/4IsXQ7VQT
	 CFkkHHu/H+921QdopOCH3PjnCGg2g3DRcq9BR5C7EeisGdIccANthVCRAVzZtsS00u3QuuiWIPPc
	 kn1T6sVO3EltFn+DLnN/5HEQYyVfWXpZ/8e1p92K/sM5JTJ3RByMXteiGecHqqF1s5W3/qgVVW+d
	 nkpDz3u5S0hCwQYK6yxrg3mwJ8UrnIeSeNHS2NhM1hCraOH/gCxdokqknThgPyHnMMInl+lyf7ZG
	 yEF3xKm3oKOfQ+OII+peWHl1wIy6ld78cCvY7/mxzwR7HBWdHeUne5mwyoK/PEgb4tBBkla+dNQR
	 odw8MQGA3/u6UL89/uAbuH38RgQGKs6DqTqufuPvemWSbhNSnsgDPdnyC5fvH3SPPaRhcHTxgL5H
	 JUKpwZQlQmCw1BMichRZ4wxOO7PTcnpITvwekREtAJ4RB4ay0cJgolVtI7DU4Tr/RC7arQrTrEQU
	 7vI/ZYCi4yV5SpNUwpHEW4n56AVrjA8UxlwVevFBH36FLQTN34TRqsDmbbrP74aflMi/icW42Vs6
	 L1CnBBdB9FiTrz0TUVw7MnN065qJTL3JhBLxYSQkAler9hDOgxRXbw70UqNGj4/73auzF2OGLPYN
	 clVOdI3TYJ0+dHWfOZ0ymcmx3lLF8nunbgisiLT2hTWwjuUv8J9Gz5+ZE/VH+BsVY6M6gH66WXZ8
	 X4CSy4gWFPXFJnYwz40F7XnPfc9daHiQgWRz/oLEhhwXG3QugUmkGeeC2ig6cjd4hyiC+TSfHl1b
	 HCDxWOUbh5kWguFkGkx/YTi4ut2CsKXks//ICPb3Bue+w1+X+NQheVIIZkDZMjGUtxnQbwBksZNH
	 zCWFaxpR5xXvrYsBRBNMg7rx2AiOWDMM25Q9tFdbT2Hd4swMaqIXIq823CfxFYiWDomkPCXbzWdJ
	 LAWOkzU5fVBcco0i+3qcCvdFUwQ1i6BhuqNF068L17DX7cixGgIV1bA+3Zs+O2x/aDhudhifQKPc
	 ttTf0Hyp3AXIMdpIDDAuJfl8te3/ZUnidRaz5FxznT3mT9pQnUqRQnEPOo
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-USESPAMBG: true
From: pikaball <pikaball@foxmail.com>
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
	pikaball <pikaball@foxmail.com>
Subject: [PATCH net v2 0/2] net/sched: sch_qfq: handle reentrant qlen_notify in qfq_dequeue()
Date: Thu, 24 Dec 2026 21:32:56 +0800
X-OQ-MSGID: <20261224133256.77b1a61d-0-pikaball@foxmail.com>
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

This series fixes a state-desynchronization bug in sch_qfq's
qfq_dequeue() caused by synchronous reentrant qfq_qlen_notify() during
qfq_peek_skb(), and adds tdc regression tests covering both crash paths
(NULL pointer dereference and LIST_POISON2 general protection fault).

Changes in v2:
- Add DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) before returning NULL when
  qfq_choose_next_agg() returns NULL (Victor Nogueira).
- Add tdc regression tests (7e31 and 7e32) in qfq.json and verify them
  with tdc.py in QEMU with KASAN and CONFIG_DEBUG_NET enabled (Victor
  Nogueira).

Link: https://lore.kernel.org/r/tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com [v1]

pikaball (2):
  net/sched: sch_qfq: handle reentrant qlen_notify in qfq_dequeue()
  selftests: tc-testing: add qfq reentrant qlen_notify tests

 net/sched/sch_qfq.c                           | 21 ++++--
 .../tc-testing/tc-tests/qdiscs/qfq.json       | 72 +++++++++++++++++++
 2 files changed, 89 insertions(+), 4 deletions(-)

-- 
2.56.1


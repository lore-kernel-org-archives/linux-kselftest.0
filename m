Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999740;
	b=BTlE22jsYq/geSJtUz6mjmznb6CLvbeIOKvh60MKnuSaHA6wJNC1YXQa+HNZ+tmETc8V
	 s8LXWSbkNthXXKVn2Csp1DHNiRUIW2NTeKquJ1HEheMMh5Kcqawjl9pqOAgD5AIGJNAQF
	 LHDl3QpPHS2WBV0AZSgiDw1zfCT1A0O85YE9w6Cv+zdyUF/LeMku1JmY/8WcarH4IruCv
	 ja6wO7+CMlZeHYHewE0Bldz0EHqkaDkIDTEXue8OoT9PyuY/AjselS87VDFrD11oZaDUe
	 wqedGm5DAtuhxoCqLhjperv/0R8J87U7vEHkJbdZgQbQDK1SjVib05Eoi02zYmaVudA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=kCq+Bpf+gn4rfOPc1eI1+0hSr1PXbL9eerQ2TgILOr3etz7M6WuTllkDtJIFcu574OrE
	 RVwxUA1CpDJftSuyEcAj1tJl3CMMP1TWynlSqd9/rYjZfh1HdFQRBE8FQ05K5qDZbLJzY
	 rfcuWVJJ3hdfuOPs9accdl4zXdhC1VcMP9bLugDZhRYrXCOSjUqg/gwN4MmFChgkNTzou
	 2IKayuItEwAhAfFSNB2CtPYUJ8lQYhr7fNtBPF++C06jHDOfQkUWV7qMXb17XjsP+gFPl
	 ECXWSLGRS4X/hPMbuSWgU1XsIGOhl7DFTN5CEpIQ/K9mKckPORLXiDn4Kku/JrgJbpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="foUKb/ez";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD879606A31C;
	Mon, 30 Nov 2026 00:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foUKb/ez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3DE81F00896;
	Mon, 30 Nov 2026 00:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795999740;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=foUKb/ezlxK3IVyAQygCa2TmERWklduwqCQ1gZ5ELmyOsd4+Eg0lmwVkKZwAD8Xc4
	 19qvgjSKZpK0bFf6O0naD//0y03Vwznc9LMWS7N5csx1wtmLfY2R4JNyZkDqJhHpMF
	 1Erc55p59N8Jrvezvwa1EngsRwBdxWUBpAzHFMNZdoCR2ltxwLSKArbS6yRrf9urDO
	 kDgZeIGrSkMQ+u0kZXGsz1rfoPTzwsynJdnFeoQR+8aEuBc96JryAnMhg/IBFSvpMQ
	 jD6JgzXeXlcdxHucGG3OJi4dTgM/a/uKLBxIWb7TDA3K0ZQYq5HT53svF4rCy8dare
	 tK9aLLsyAmj/A==
From: netdev-bot+sinfo@kernel.org
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Yotam Gigi <yotamg@mellanox.com>,
 Thomas Graf <tgraf@suug.ch>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 0/3] net/sched: fix the add notification of matchall
 and cgroup
Date: Mon, 30 Nov 2026 00:48:59 +0000
Message-ID: <179599973917.3305.4944259343041683692@kernel.org>
In-Reply-To: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
References: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

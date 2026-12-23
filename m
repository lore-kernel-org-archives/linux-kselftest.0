Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026019;
	b=WE8+CQKCOypDANJtUJX2dguSyb/mGimeI7lHxyfBBWuwl8CaDLQ59Q9CaUw1e+351SdU
	 ZcOU+C/vHd4RWOqwQzZ0KI5waH8clupYP2eptI7g/lsskEI71sqj8kwnwOKLJE7jBQmv2
	 DRXctI41IRlN9MjwwoBlnGZ5YKkmVdPT4+yE4Ing88QmZydgelBVi0ULLPW3YitRHeqao
	 Pc8gX5mg4l5WB71YmNRcQ7Ye2PGE5ySEoEvgmaVkB6FSFwaKLkoXGMkNXVs956io6BryG
	 o5OSZkaPnvkSYwEq/7KoaREKk12My2zE60v+jnZUiX8hMclGu4xGEkK5vBuwgvByutQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026019;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=saP9lCpks0lv1iw/OqOKcpaC6jtXTw/ml7PBQKqMugE=;
	b=K2AwwV9guz+AC69Vdn2d78wO710AqhpFRiquEhztPfR3uXQtIuAH5c/Y9hGwl60jxFfo
	 YkGzUuD0mj4Abzl46jDbeiD4xDLXNRm5F+tALRIyMi18t+BRedbgd4u1OChsGC3qEt6Q8
	 wkl0XP3aurNjF/pAUrOKaLdCuw6tx/Wf4ohuB+H0/UWRioO+S1kcfXjjM2xDEwvovlJnR
	 qVv47XHciN55NCmcNPuu1OE83NSJj3M32FK9VHFf/nMjI2DFTIg+9fXbUKnTR7LXyr22Q
	 q+5WImVyEJkUEQrxxCb7rzVw4/xDXgUUvQpbwrIUgHbQMeGc1wbvA3Dqhvr+bbRxTJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=eSdDRNFO;
	arc=none smtp.remote-ip=195.121.94.167
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75539606A337
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 11:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75539606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=eSdDRNFO
X-KPN-MessageId: 9b7a9a81-fec5-11f1-a69b-005056abbe64
Received: from smtp.kpnmail.nl (unknown [10.31.155.40])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 9b7a9a81-fec5-11f1-a69b-005056abbe64;
	Wed, 23 Dec 2026 12:40:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=message-id:date:to:from:subject:content-type:mime-version;
	bh=saP9lCpks0lv1iw/OqOKcpaC6jtXTw/ml7PBQKqMugE=;
	b=eSdDRNFOYT8R7WosBeNlcjaeNTnRy++YZOj0U/qyiC3GmHHOp/8yYLdCXqr8Fu0ydjLq2qBUBzJFh
	 Lzte3jHlXxdNf9CFknWx9xxYMTDAjGwgf/W3NotBnx+V0z0N7gGa7TrbHgB3HYikAKGju5429b+Uyc
	 ifWphc9SRKfA0AXjy5+iOStwmKiUGBnT8vBr9CfVqAkdkw0GjPMBcjZz9xK1noaHIrV18RzO2AMw+2
	 xCMWbMtn8JLrLAsi4lH3WQAQHg37TRsi5ldskorj3HVNMB22EV1bNXIAxToHlaoaAGWgEpTnbbqR/4
	 nX+nNL5+VnT5mfC/DnFweiuiXHxydkg==
X-KPN-MID: 33|bZE7sYNDuaX8di/NmAEaz0h9gv21N9ld3LqaL40PNbxBN4rY/TR+3hvWMht9bu7
 yoxuonIac4rwWYX7KIEoA+MfSSHcJKsK9eYR93ikK/+8=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|PR1+gNZn9a1nPZ0wF/BEXyxdz6QMg+jCQF8huCQ2cOmek5JIx7GhOCMPND6SzH/
 hiJDgT4FLE2WkOwxi6C2zfg==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 98ae0fe2-fec5-11f1-be44-005056ab7584;
	Wed, 23 Dec 2026 12:40:09 +0100 (CET)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] selftests/run_kselftest.sh: Report failures for
 missing collections
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
To: Taiqi Ding <yinshibai114@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
In-Reply-To: <179790647555.33736.13837188157915614869@gmail.com>
References: <179790647555.33736.13837188157915614869@gmail.com>
Date: Wed, 23 Dec 2026 12:40:02 +0100
Message-Id: <179802600280.3646083.1912140611308737449.b4-review@b4>
X-Mailer: b4 0.17-dev

> If cd fails, run_kselftest.sh skips run_many() for the collection.
> None of its tests record a failure, so the runner can return success
> without running a single test.
> 
> For example, run ./run_kselftest.sh -c size as an unprivileged user
> in a readable installation owned by root. With mode 0755 on the size
> directory, get_size passes. Change just that directory to 0700 and
> repeat the command. Without removing any files, cd now fails but the
> runner prints a plan of 1..1, reports no results and exits with status 0.

This feels really theoretical, the umask would normally be set so that
the directory is readable for others, even if it was created as root.
How did you run into this? Otherwise, no need to complicate the script
for theoretical situations.

> 
> Report a failure for each selected test, as runner.sh does for a
> missing test file. Distinguish a missing directory from one that cannot
> be entered and continue with the next collection. This keeps the KTAP
> results in sync with the plan and honors --no-error-on-fail.
> 
> Tested with dash and bash, including dry runs, filters, mixed
> collections and the installed kselftest_harness and size tests.
> 
> OpenAI Codex helped investigate this runner failure, implement the
> fix, draft the changelog and verify the revision against review feedback.

This is part of a cover letter, don't inline this into a commit message.

Thanks,
Jori.

-- 
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>

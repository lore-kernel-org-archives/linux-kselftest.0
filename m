Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.199.235.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653043;
	b=ipmMqTO4Zoy5PrK5VlrRdyCzxFNGLLRDXSy+HHVeiyvzWL30Jn61F+X6splY/N8j7S3o
	 qLupE9zYEYM3GYeM5AMA/JV/ybufNCn/4+2j6aGYA9sFKpJdjmbSQxnqjSI1PBxdI/Tzw
	 V/EUSfFIJmwHMA+8Wl3qI9MuYGh5LVeuucYt9hIas/N6NweYCHzPn28CL1Bzt9I4vwENF
	 IQ7XFmR1SQAydnmXmwYfYxmroQwubunQcn/rNZnjbceY0Y/L76JkBvp9yN433zsTaXty1
	 cnCJqmTp4kJszCh8EFN5Zqi1y4sVFd26BMF5dJGdaCozwRDunbErsjblVKyv7dRFf8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653043;
	h=DMARC-Filter:Received:Received:DKIM-Filter:DKIM-Signature:
	 X-Virus-Scanned:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=As3Qg6hor23UO/N5O2YdG4z2VBG22rp64MeHdsD2on4=;
	b=XQ07EKA5ytvvq19CL7DzuvjEH5qTH9VowNrnjVjFdLtoV1QZJtitNCM5MNOGoKLWej9M
	 I9V+Z+SQcMCoScYZl++oniPoMETfnRpl9x/tss3VIl+ojGl69ZR41CEvIgojwYoZP7kat
	 9Go9SFnG4dkIq+DdFdaOeQ/w4qlbfGkZkuSLq5YjVHB+oo0WBMhWTiJKuNLvSgWg4B2ra
	 IFjEDEo7Ph7q/aTztAnQqfx214ijqMM8Z/cuxQhErW4UKrBNjTACoXmWC+AJghmzNK3nf
	 R7FgFgN2BWduifaj5jmysLUOw7hswgKa9ZWVuLq2Zt+ynjFyUubWfB+M2h6iVUHFH9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cirad.fr;
	spf=pass smtp.mailfrom=cirad.fr;
	dkim=pass header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=mCTjwCg0;
	arc=none smtp.remote-ip=194.199.235.221
Received: from retz.cirad.fr (retz.cirad.fr [194.199.235.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD96606A6BB;
	Mon,  7 Dec 2026 14:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD96606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cirad.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cirad.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=mCTjwCg0
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id 5FE3520D7CD5;
	Mon,  7 Dec 2026 15:17:20 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id 439F120D7CD6;
	Mon,  7 Dec 2026 15:17:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr 439F120D7CD6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796653040;
	bh=As3Qg6hor23UO/N5O2YdG4z2VBG22rp64MeHdsD2on4=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=mCTjwCg0GbIsKsZYl1nAyFFsr6s+lSd9N0oD6bjFn9Yz7lN/abfhrsMzTq9+K5zgZ
	 ZBbsRD5zRVry7I1vhDncKcAJygPLKQN1kXSkrm/oFfH9mLOg6LjenXxuhZ6NjzBb72
	 lvzTk+DDeRqr0i4utkTVM8YS2qY6p8A+nGzsNvc/ylvL4TO4/gVtorMnKotwDotTX+
	 VtqpDtWSc30SjR3vGRMDcuUw+RsnzZf99j5ez4TcJnIR3lV0B+ZAgpqFeF1ZBZFTJ6
	 9DdWzqMyn9WknKPIXGJig6djUjVezz3hjpxzJXxLQKfZIyxzdYfV1adljSFqp2BnCT
	 +L8vL3g+l5G+g==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id 1gEFq-a2G_Pr; Mon,  7 Dec 2026 15:17:20 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 935D620D7CCF;
	Mon,  7 Dec 2026 15:17:19 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Ze Huang <ze.huang@oss.qualcomm.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Shuah Khan <shuah@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Sergey Matyukevich <geomatsi@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] selftests: riscv: expand vector ptrace coverage
Date: Mon,  7 Dec 2026 15:17:04 +0100
Message-ID: <20261207141706.415962-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Ze,

Tested on a Banana Pi BPI-F3 (SpacemiT K1, VLEN 256), v7.4-rc6:
validate_v_ptrace pass 14, skip 6, fail 0.
Testing done with the help of Claude (AI assistant).

Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI-F3

Fr=C3=A9d=C3=A9ric

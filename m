Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795919970;
	b=37twMj0B2zN3vgZj/6HFtPS0yRUwOii921Dzzfa+SALBuCGwK6i0UCHNjYKrUXhCoJWv
	 NZM3LrtpYWY23OD28Shdja5DBBXKspee769SXgMfeC70gKIhdnioVb6eAUl+AHzyXf6/D
	 CcgWu9Uv6PSboJKPGrniweyjUqOAnvgk0ueva3FoshHiyw0PGnDU1/NMk1nzqx7sAMmir
	 1h3dppj8VHvomkx3mxbP9IbEJveEs2ZDRpCCVymRrpAk16HGee/+u3FYP9wyb6oOYyxq3
	 K1Hc3irRtE6ti22Ypn1vhHpIYGOmzh4gVC32idMFw6LfeWXxefol3xUiuQN2MsTas7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795919970;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=f0ef1+cqNWec1X+h1MrMRJK91yBfRKw+I8gcpqcORqY=;
	b=UP56xp49nx1FGJuL50S92fOwh1ErDtFp2ZncMot91XcXM7bs5A4EamjM8+FFYo7OOITj
	 +Zj//+84tVBRj/BWJ9EnpTTLyakiXmV7noJDwvn6/9R+nqkB8sDoT/rBz8yFCohCpGKGa
	 CVCu+hnZc/SdVkAyBZPKYWrSmMosZM6EyNwjgbMX3fkuES3tr4yAw/cY+8tJJsAVZXMgc
	 dc8vAZKVU5ODRIJpJYk0C4P8HzRM4a2A4VdsBVfcjH6rJmPxFz6PLTOChkAwh90WAmpt+
	 wGcGpwa640t8R6rpVGVGXBxwodmz3+rNRuISntvC3uFA9CkCvtCR2jDzPwt5Zq9zV7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=bWyPdH2s;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=jRCWl4XY;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E83A0606A323;
	Sun, 29 Nov 2026 02:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E83A0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=bWyPdH2s;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=jRCWl4XY
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6AT2cjhX003114;
	Sun, 29 Nov 2026 03:38:51 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id AC6C61203EC;
	Sun, 29 Nov 2026 03:38:40 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1795919921; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f0ef1+cqNWec1X+h1MrMRJK91yBfRKw+I8gcpqcORqY=;
	b=bWyPdH2sbKSqGDapcnGm5Xvc63jsC8xASTmlTp+S0XZdNAuXL3nRp6zuoj2HbH6zaLo56q
	C9Ejh+Tc82Yry3Aw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1795919921; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f0ef1+cqNWec1X+h1MrMRJK91yBfRKw+I8gcpqcORqY=;
	b=jRCWl4XY6HIbLqbRvfPx398l1LJg0UmTeYRQQ0setPdBbH7UsSJ+c8f7I/rSaLI7YS/N9k
	s/XESdwJYlhY2k/T9C4M9wppWcY4ZYkF2tM5J8dVVj9Jr3F1nbCVnBAN2X1d4qU3ZLuQyl
	FEa/3ZdyUUxXN42VD2JImIdE0wy32V2bmaxchFMu+rmp0zO6EFAARzF1z1Oi6GdV6A8/hO
	qR3Dk4AK3OUvK1eW7aN2meduHHPoVqnkZaIr0Bj4IuK9AiFrclUfnDgWvdCMh7Xs8zlstA
	HDECyrJ5Wbos2U/uAH7dWH+IZ0pLfoG7XLl+FcF5Jblt/xPUg//DTAy7mZsWvQ==
Date: Sun, 29 Nov 2026 03:38:40 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        Shuah Khan
 <shuah@kernel.org>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        Hangbin Liu <liuhangbin@kylinos.cn>,
        Stefano Salsano <stefano.salsano@uniroma2.it>,
        Andrea Mayer
 <andrea@common-net.org>,
        Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net-next v5 0/5] seg6: add End.X PSP flavor support and
 selftests
Message-Id: <20261129033840.46dc8c08c460a5d9914ee56f@uniroma2.it>
In-Reply-To: <20261126-srv6_flavors_endx-v5-0-4d8232eec404@kylinos.cn>
References: <20261126-srv6_flavors_endx-v5-0-4d8232eec404@kylinos.cn>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Thu, 26 Nov 2026 14:27:22 +0800
Hangbin Liu <hangbin.liu@linux.dev> wrote:

> This series adds End.X PSP flavor handling in seg6local and extends the
> SRv6 selftests to cover it.
>
> Patch 1 splits the final forwarding step out of end_flv8986_core() so
> RFC8986 flavor logic can be reused outside the End path.
>
> Patch 2 uses that to add End.X PSP support through the same
> end_flv8986_core() path.
>
> Patches 3-4 refactor the PSP selftest setup/cleanup so flavor tests can
> be added more cleanly.
>
> Patch 5 adds End.X PSP connectivity coverage and updates the selftest
> policy parser to accept an explicit action field.
>
> The goal is to make End.X PSP behavior consistent with End PSP, while
> keeping the selftest structure easier to extend for later flavors.
>
> Run all srv6 selftests on debug kernel. All passed without error.
>
> Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
> [snip]

Hi Hangbin,

thanks for the v5. I'm looking at the whole series and I will follow up.

Ciao,
Andrea

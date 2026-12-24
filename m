Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105944;
	b=c6Lekq4sqfCe5+dP1kuB4TNJprTbgR6fKq8rpgxuhnlDedP2k2KnK6HwgNLK0rMzcxoJ
	 WdamKDoAMv7Hv0lU7iyRU1PXnoyeMGThzmSKs40ENatfzgHp+ZBpjXgB/PzrWs/C3Qs3n
	 oD0u6uxZ2u6i2AqqHq3+rLtlCCe7BiaN4zxlrz0meaml5swFyupOeW4K/1Q0p02fUn8u1
	 qno8PnR6eT7UhShy2qt4Oz5f0Po20HxlLjH6H8ANXI0ZQ0tBZMMUMZjkUILRja/73wqHV
	 TXXwzOv98faaKefFDDY57wNdvQ9PYsPt3x5xFJPGpOFwhZTzklkZhzHHadShhua0SSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Mhz0kNGjlnqTATyLyZYmzAI6KinYTl4AzNcao2kAz68=;
	b=mtF+Hhw3DcSOGyFikLBePC3aN5HdQB9h9WYAf5brICkdF/J4u/4tjOLJeqKlHF5JdECh
	 2MWqXcyWUBrhREASe5J9d4wLYs1W2RClfYGFsJTKkvG0hasdXctD5koz/a7MKQoW4+rYo
	 D5Xm7I3UGrxaiYKMYdBBaPPj5GbpQJmqXZ2fFpRWuDPDBBcsmr0NmD3e8Tqf3JGEZtlAC
	 XTqCUhgG7Ec5wTab40yO8+bumTuQDIt6R67OLIrvG2EyCApA0KpFqRNbaNRdBgnSIXKW9
	 5sXnM8++R2ouuYbHhCT2VlpEMuNgvK5f+Bl7Uf+UFnKZv1cRsdsRol08xm691NT+s0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtewLjIY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E48606A31F
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 09:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtewLjIY
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6820cdfc8dcso2540245d50.1
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 01:52:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105943; cv=none;
        d=google.com; s=arc-20260327;
        b=KsQERRRgh0aUj4K/Be6YIc8wO7fsYUxJIpaasJkpF1DqcEaHXq2RHvj5M3/qOrD4SD
         7qsVpKJHTPKcWY8pZIxFJjkRB6ubY9atx08YgvZfD0lciYmavjFgHIcs+dKPIlZPA+wd
         cnVA01ofTkvE4IyUZZ0PT8t5jvJJ9XDMlDDXSPjhGPO9QkFBXOufKkyAAluz6IJ/rUJ2
         wmhHELrM8R/iTF2Me5+x974EinUz745S1W5xRAtp1G+THaAdqYaH2caxHBdGzelPHdPf
         gky4+5S4Cg0kiQlxP4BMhxEkPnY4LnZuCLuZRZdmyHY3Avh6RJdJr3Z/auyMHZhouHtz
         N44g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Mhz0kNGjlnqTATyLyZYmzAI6KinYTl4AzNcao2kAz68=;
        fh=lQvMpgGnws7kT7dk6ypX+oRzOeTgosegRNkIjAsEpuw=;
        b=j/H+gqWis9CEoRmgtK+sRd47icT92a/fVXwKyZdzrKS6MATLe2rPA/ad7ahX+2TOio
         NNsPcwmPj+t23eUsnIHs1oa2qDjJiOgsDuJJNTDuT8A1V+qyoMCtkDHofyQu1y1oHEbm
         WfiMbV+pKIi4r0D1LSQnseWOm1xXlYevmzdsexbM54OpY3teHT+id7wE93jXZNS53yhs
         h77fhPHd88EYxoonq9cIS0l6cWgAcpG5rvUzCL15AIkXquMr3T6OYvRMyC/6zKz7PBDh
         PkbYvvw7ObCFvLBShsavURPj1BCKRFahVrfwg94UPr1DsTegoorSs+sTsQbVtw568tg+
         bWjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105943; x=1798710743; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mhz0kNGjlnqTATyLyZYmzAI6KinYTl4AzNcao2kAz68=;
        b=dtewLjIYdr2ptCvKX1/h3q8vdCYkXBRLyaCVg7v63gVakPzVqJzNGj8Cw8zKtpbmR9
         lIoRmb64tKxIekncZsG6aYAu15iGRBaVb3HGddoHTyEaC3LYbWdIbYPMdM6Az4OFxiDH
         NtGQDb686XZFiTgdybqnjSJa/uaW428KH9qkuAGh6e4bOgi+pyir9mSKuMUefIhduzV3
         36OX2luVyAOeC6gyR4JMkwHrpYjMul263KMcEK1ohNA7LrWWK2EKUSfF2uhv3ekG9W0w
         VVmtlC5uIOuaBipj3wiotmjhL8L5qn9zEYWnDHUFgH+xCTdg5Uxq24as3m4YnLLitdVW
         KF2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105943; x=1798710743;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Mhz0kNGjlnqTATyLyZYmzAI6KinYTl4AzNcao2kAz68=;
        b=ouMQtBxfMALcTVYCNSrvzn3fuKPRlZnpji1frS2leP6JRj9msdCHJkEZ5LJRjMn0Oa
         uBD//oPvIheAVUGglaUxiX3+nhnpQ6UUq/qI9wZEEJAXXNn3dV+FVEwlOH2Ksffe1fAJ
         n+f5MRAclD+S/s34mx/rWIOqqQQyRtPYH0yXbr95/+ZoylQsaBpUMTeP4rg7FSdOyQ6Y
         ncoi2mstxVqAHQKbBwN3MhMzty6uGo2PpoZ5KtbfX6RBbjY+Fp3mW6A6Da98JupdR//J
         b8TtWyW+pD1DCOaG9Y0KTb20fktOMeMMMxPYeziq3IwL+pYLXQreqg2oFTnODp6MYi0I
         qWpg==
X-Forwarded-Encrypted: i=1; AL+hErEgSnobuVn/RGM+zPGKTOlByahnGYEbyRtV0Ps5q50uHt8+fff4BYA685hQFez8JN0ttLpbllaCD+6Vga6mRrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsBOAnYPqQZEMZzatTU+ob6l/4gmDrIQz38L/2fpDUTwx0JB+c
	kkcWtuT9yxjnQXYBCUZLscj/+Jnj2wvn31ok4JUa30cmM4G3h9NT18z12wJ8p3Y+bcpNMKJNtIa
	U/Uu9QF0W2vdu+eSjo1lfq7QKH7YXUm4=
X-Gm-Gg: AZFdTZc7Xs5chyJLikRRPGeuteHNWbPFJEO0PBIxICYqR9U4W9a+U7Yb6CBgns/3hlG
	9e0Ou/LWmjdlQrG2M1pNRwwYYK3vxSodKLyzkcjU+gaCAmcX9RGMOlRtVQGee5ZG51vvWo5vYM4
	x07NSF8HVN9slDlnmBZrX9jZemq/RdWzQMutQGaygLKbXzL+Cz//Hce7ApXP+8X6aM/j2W6zHfF
	2/ALhlYdJPMb4DFBat91Q6vpz62pEQTLSvdqKoJDFI5FeN1Jgyz7S/ELu7HMYhb4/xQ1zeAUPht
	ZqAp+u0yxU+wy8b1UV8M+MPHvP11qx7e3acP0LrCq4IMTGaOQ8kS5jJiKRBzEOyT+KGhlH7316c
	SPBkodG3i28u3VHfE9qty4mRmnxRXjgDimWMiM3LdDH+O7aZq2tFg+i5GBeqdBqfRHb3sTepanw
	CznvJuGmrGtcyP5W1/zbmpmQaCyFF+krB4JT9QX6eki+ksnfUm8qILqNodB288wu8RYvkeMJwY6
	LkvPDXisgdKa1vPw/YtahjwrcVqskZiOVHjlAhf8f3VbKDfTdppd4J2AzaS1ZaMI7zM24He5w==
X-Received: by 2002:a05:690e:b88:b0:680:a868:925c with SMTP id
 956f58d0204a3-6820e999253mr2970464d50.6.1798105943137; Thu, 24 Dec 2026
 01:52:23 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayx9Xleg8a1r-CaI@fedora> <20261224065001.652-1-goodmandqp@gmail.com>
 <ayzgm8O3v1Dr4KZn@fedora>
In-Reply-To: <ayzgm8O3v1Dr4KZn@fedora>
From: qipeng ding <goodmandqp@gmail.com>
Date: Thu, 24 Dec 2026 18:52:11 +0900
X-Gm-Features: Aa3M54qUXxRM_9YoSjAVtmgNEEWuYBmIAeNVaxJSIv-dGfk0hJK8e8PEuiawDRw
Message-ID: <CABgadCsBr0j7agu0NhYUuxBubp2uioK9xDffN-goWhhqSPLJuQ@mail.gmail.com>
Subject: Re: [PATCH net v2] selftests: net: propagate arp/ndisc test failures
To: hangbin.liu@linux.dev
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 24, 2026 at 05:06:35PM +0800, Hangbin Liu wrote:
> Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>

Thank you for the review, Hangbin.

I also looked into the two medium-severity findings in Sashiko's
review of v1. I reproduced both on v2 using the actual test script
with mocked namespace setup and external commands:

- With -t 'arp help', the script can return 0 after a verifier failure.
- A later setup abort returning 4 (SKIP) or 2 (XFAIL) can mask an
  earlier failure.

v2 fixes the original false pass when the test cases complete
normally. A candidate EXIT trap preserving an already-recorded
ksft_fail produced the expected exit statuses in seven isolated
checks. I have not run live namespace tests.

I also checked the v6.1 and v6.6 release tags. Their versions of the
script lack the lib.sh prerequisites, so a backport would need
adaptation.

Since v2 already has your Reviewed-by, I would prefer to address
these remaining exit-status edge cases in a separate follow-up,
unless you would prefer a v3.

Thanks,
Qipeng Ding

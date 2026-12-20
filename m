Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797786307;
	b=gpWaFydp9Oy+En71d0nyQnAwvBxc5WAtFnGKdTAerMXSgDV+VSXUIgK8hBHMAJvqdvYJ
	 vyEvV3Gw5Lu2rDmlnV1rNti70oxsCZMf7EbI7Oy7kf6fBC701KT/wRNqoAB3yDEeHsEd8
	 a3Z9d+iK9bZmg0kikux7xq0Rvy/4m+W+h/hrRYMjdGShgWPdyV4374PxXuVqnFMZdyJOR
	 QcpEXUZL0gbEHHx1wNaJe9SvKjP3uarmW/95Zr+Rr6tC0Jp4l5DObofqJ5YF9k+WOh7Sa
	 NHA4LSH1s/KBOgTzc0gxeqCoblZgh8PDha7TsY+Bqd+U1ZVi2hXOQWviK72rQc1Jd3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VYFW1839a8MlIhmenvfLzdWlmIwRvA62VDqUOaY0NF8=;
	b=b5hk8j00WpKQqxx8BCgAtIyTRkliUaoe5HjdnO63sUvALSemr1aw6qNq+yqRp6L4DVfM
	 mdpRuIq6VYCrz+XN+BmwhNTtBaPwGQn25sHUSwJCaZIu/m5aN3arU4BDlxebBFLV8Tbnc
	 8ISr9EL3JsHFjdLWtrYJghva2GTHg2EmhdZoH9y9EZ25RTPsdYm5OhQP2dtGm5gPLzv2k
	 H7d/tJXnAbKHQU+u38N3MpxSBaiwI6I8cpKfW5jghHBW3p/G+pDeoI1P57hSOhjD8e9Qu
	 7R0zySnoMsDO0PPjeZNc1LGa5J98yveboRILH/lyt1JgC85MESr2w2XjDSO0PGO7X/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=uMWrTNnX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756C4606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 17:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=uMWrTNnX
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1598256b3a.3
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 09:05:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797786307; cv=none;
        d=google.com; s=arc-20260327;
        b=CjW8bVQaU5ezv8iOb32eNsBXd3Qz9uYovzfy8wC6v2N9upYXS6+HzKfLQU3grdc5b+
         D+IgnoAvpNkTdlnMOtlDIy/k6Y6VhuD02oLcy/2ARc16XC+tMLULdEt7V3ZMGfyRWtkj
         d2XzE5Gs/JACDkK3F64Y7WpwbJ4VTW1idvelG7mqOz0CjTjdmEJwFr3tY8oqzx3PLMpw
         qDkKyhNZ/fJGAQpkCkLAsWJAc7dkIBdkvayT9Rzj5/c+akhMSTsKnLvTlufN6ZM1/Amt
         IziLU/G1NhTwlZZFa+b+cs1RN1PVxnr3gYCY4uVkMLMUZaZwLcHaVTtvxAQYjqelHBjG
         W3+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VYFW1839a8MlIhmenvfLzdWlmIwRvA62VDqUOaY0NF8=;
        fh=BzRq7tS307t94Yh4lqCkcjXf46rOiN17BMkQeWhQDGI=;
        b=Dn5vAe1XUlBAXY5H7VsCnbViuKC/RHgVWavZfeac0jtnrmSuRUpcbQ3PEoh8DNR2wj
         5FCLJQta3V50hw4T40+YOa8l9UwAunTyH08BZtzk7Yj0SofaBePS6eb+iqPv2XZ7arKI
         z8mofJwNUE4VrAYYJfDWLiLJ4visy06ISXjSjeP/aXFy/RB+b571u8y8T2A3WbNvBTFE
         aVL6uSR+69WB7nJP1T38VA8MTgxzBUeQOYHPEExL13TYUmFStMk/H+mEn8lTRsupSHHk
         X7BxV8JmCTnoTUZu0dSyo91RsVmcq7JkDWN1UarVfbc+YftwThWsvx6W3Y0Y6uHipJ/X
         RpHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797786307; x=1798391107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VYFW1839a8MlIhmenvfLzdWlmIwRvA62VDqUOaY0NF8=;
        b=uMWrTNnXTRJuilqfgECP2r/dStWfWGPeFewvFFJh+sCLB7mO4PpVBfQxU6JMXCnJxk
         sPk3C+btGDi0MfNQJ2FTcFNSib2F4wjMwOPREc4fUs/3nr6k9PfAhpwhwKhMtjEO3hAu
         2BmyLJ8vWUe7xhgSH6uossf58/L1M44N588FY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786307; x=1798391107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VYFW1839a8MlIhmenvfLzdWlmIwRvA62VDqUOaY0NF8=;
        b=0bTftk6QJy98BDmHAvYjTufqA9bMI8O3lC/WEWn7tcjWJ7ymQtC8o+Qa74mgOZfXTm
         elAFolEWR/PVpCsx/SY4hO11EZDtfLakVuWzpJmTLYFqUO0VLCGKi27RnyGZ2GnCKSS7
         n+GWwt+7NQWjfBXTxG19JHhRU3KcxXxpcvugqRH2ovpJ8q1BT7yN5QrfNX4qQS0PqW79
         R7tFlOezbadzM8EasRQgI0b2hj9u9mygEAUsyKL2BZtvg5KqRhhFPcQegcxuroYzcmqF
         kqYZHWbB0tBD8ia/4MEHmd3T2x3S1iVhP+B2IXdI/KAacZAV+TlSxleDcg7mFuxAqShb
         pD9g==
X-Forwarded-Encrypted: i=1; AL+hErEbJPr3ilWwZPzO7rga7YLeSDLEnL1jBfLm9RsyB454LQ1m2iriuvXz/uuaSANcS+ctiMyydkd6rNeUlP9jScU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOyRlR+kPYV7PCZq6YZoX8ln9wpSWdoFg3XRSopUZEpDcfr8s1
	2Y6y99NYk1dTiP234lbXPrZm7nqdn5KdWRsW8YcAqGcCELVeLsZCR70nOhez57K6plsJZk73ny9
	+hJ8ZTGGWxKeboMGvc8nLBb12bietBXCgoZmoPkev
X-Gm-Gg: AZFdTZeuCeV4dBjrCKNKG5CtvxjM7km6UTcPRfJLtGdBBgAVp4Vj3IxrDeIaCWEp20E
	OWObzTxabTmLJOuWhIgTswMmcaEY8zZwG9yVFHjXjAgxCoKfZQLxbtgu+mf4WG1ufT9JCbkrcWz
	iUeVx7SPOLN48yFnDYpVGVmMAMGHXVxJ9aGLkZhs21ZpoA53c47FdwlYRu9KOhm+Dkpx5AraEwT
	CuVdbVQPv87hzf+xBdexqe+QAefZYrtHnpVURnnNNpZnkBgv8Hkrej5bC9jKWqS0xsLoYTpp1MU
	7GdCq8qt4+Sjk6AVUJ5mHYFV/zBstFdBCjFNjmZlQ18dIlOb1lFwy80gZ+HPDPR5rdzH/UGqm7R
	5RY0MxI0R4scG7hTBshl7RTerRX/CrqY2U05xwBrzeXb7ETXMizQKZ0/Zte0GeDQJllqWqXIMMw
	eozNkWmeCF8PJcjJTiPzx9JCU8okrYRqMZTpiF0zQ8tVozpW+MDhnk93AnU0C9498hv/SPVLUIZ
	aghtMO1bDXU4aCju1M1fDjvvh4z
X-Received: by 2002:a05:6a00:a0c:b0:8e2:3cd6:4243 with SMTP id
 d2e1a72fcca58-8f246d4145dmr3150145b3a.22.1797786306775; Sun, 20 Dec 2026
 09:05:06 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <SER-FAOP.v3.r0.20261216075206@mojatatu.com> <20261220065456.7600b46a@kernel.org>
In-Reply-To: <20261220065456.7600b46a@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Sun, 20 Dec 2026 12:04:54 -0500
X-Gm-Features: Aa3M54qIe0ZCjyJE7v6eeqrTJghzFB7maL2FU-bYgZ7mH8jP0iCZ4bY4utUg8IQ
Message-ID: <CAM0EoMnpTfqGXZqRTASzD+VP7cNor=aQPqPgdLx4+tqHCa-nnw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 0/8] net/sched: do not commit a change that fails
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	shawnq1@163.com, victor@mojatatu.com, ycheng@google.com, ncardwell@google.com, 
	mohitbhasi1998@gmail.com, tahiliani@nitk.edu.in, lesliemonis@gmail.com, 
	vsaicharan1998@gmail.com, sdp.sachin@gmail.com, gautamramk@gmail.com, 
	david.ward@ll.mit.edu, vinicius.gomes@intel.com, vladimir.oltean@nxp.com, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 9:54=E2=80=AFAM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Wed, 16 Dec 2026 08:31:48 -0500 Jamal Hadi Salim wrote:
> >  8/8 selftests: tc-testing: cover failed changes that must not commit
>
> trivial conflict on this one, please resend just the test

I'm completing the retest now; it will be sent shortly..

cheers,
jamal

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605047;
	b=Bn2S9BQBkzXdl3KTLKFA4QHcadRV7fj6iniahrrQx/JG14KLhu+rgqpCc8AdtI62UmN7
	 9SGBvpe5pl51HAZNYrx9RS2Cx588qZD/gqHylpQ/PwMkTZVe7h6xAcv35GtoDFNBzNviD
	 oL5CapFcr8knw25OuXggZ4ripO/eIUWlaI9CuTJi4kvAtYFjdEJhIp5KQIjYEDber3bAl
	 KYl0VSpT0Q41DcfA+jVVjrqA9l7E1MIA/X0LT1Dt7qCHvkiPliu8qmg5yfp0q9k+NfswH
	 YvtTb5TuFPv24Uapvsq1jFmsyafGLCcvFJ6i33w1no4YGtnb4nM4s3udgCgn6Ub7vRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AYkA1uVJ/RzjbuZTHeW9gPBncJqyhm6wvFM6cfS4Hi4=;
	b=AMUSqXbCO3kjVkypub0SnKmk4Kblj0ybuj07ODPJJ93q/+WAmV3gYXDlGF8oYcVyZJrR
	 C9ai7XvAhgvhxHlgIZ+lKJZ/ZzlD22Xd38SDcwMh1mjTRE9usPt34iVpXtoJkBsJsw9FM
	 ysMuTZ8jCbTAnc3gqjYBz4PZ1+kAG4i0pXFB3i3JY5StDugWzCNDLC83Gkw3IhqEud+PK
	 RVgbIH7/8/gx9ZIDpPusX76LvKP2h1h4rGty5t7NCD5IQMuUtP1CEtBzgBBNUkCh0fJ7c
	 WVxF8lYbvE1e6meCdDuawQO4ju641fAGAFPkas3XVaxH90/px8djIwggOotoIg90urg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8Gey22b;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6CC606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D6CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8Gey22b
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3bd7eed7e58so2981101fa.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605045; x=1798209845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYkA1uVJ/RzjbuZTHeW9gPBncJqyhm6wvFM6cfS4Hi4=;
        b=r8Gey22bTmk2CImGHPEDmUOQAJt+DdbDhCTPqK8Q4KNPO7IUmD8NADJ9THOQexfc9O
         4dxxPc8rgVf4wq+X3Sp/XCY24UV8Vsb6RiUR6+UZmIQCeBAMx8gKJFgbL+JuChBcu+Ji
         y9o1R2MPu+0OHdV97DemhxPLx/AhH/KDuM2aqoQBxKnUDhpc4ZoWJbhNRcA/CLt1K38d
         k36uUHWFizFvAm3sJDCEmYGcWyCD7LHgV0c2EvlQhZzwOziAJznL2RsbZfJ6f8N4cSH6
         unY0l4Qut5/rlDqsGz2wiydeQBAxHO48DSj14b6Uc7Ub9LvknAPIwrM2CXl1RgcY11dP
         q1rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605045; x=1798209845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AYkA1uVJ/RzjbuZTHeW9gPBncJqyhm6wvFM6cfS4Hi4=;
        b=Y2ata17l7z26+PcBmu9KUjKLKDD0BNjuvGXpjRFNyhv2EQK1ccjV7xL3FvEea4xgbW
         7ConQFXiiXmKVoMZtPwrFT1uHiVoEK6L+kEX6MQJp8YgWmvNnE7EP++xb28sHZk5qcMw
         WOZvK6lSQcedF+/wyLFRMTnrU+oRuEDaJRIkCNbgzYhWOJQlenue5WmCsD0nlfOAEkRR
         UMIUB4Gmn86PaxyoZUOebFC+jD/kkEBWSDy/bnbx0jlHHidcWRk2uEAiuuEFL2Knr3A+
         6lQ5PxgaldyV69XEInRMxSglQUa2D4gC0O0JZjAwCk6bfmVG2Qm9g/fyDM+iWVVdk42v
         xbpg==
X-Forwarded-Encrypted: i=1; AL+hErFroCVnwympuOlBvJTIQ2cl97jDxXgHV6XQ6G8B5vqtDI7W+npLODutvUVuPSHXjXBHrJjTN8HanALIjnJHDPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwKaVcKPe0zAKTbMtDQ+HQh1d1JCgM0/FDcWmrOw76JW42gHx/
	b7DR6qU2vw8KRcxSUgIIKZkNhrPCW1a2qgCM82CXHGUddbdeBwBIo9OM
X-Gm-Gg: AZFdTZfJ9/H2KM3OYXfyyZsO40IdpxZ6LEto1KPVRQCpuHZkh+KQjUpkHcwZtIEO//1
	qITV19FsY/rufKaUrSottZzSfyw5eYIoLVtRn7QoYPzXYtE8O1Pddf3/H5VhCclEwSF5a0lkq4Z
	18a8kD/RzcbHqFzgveDrcKCR6EhQO+pVE6IJFtTqLMsDyPyVxZ51Bc0TCbYbD8OqZVxm79b+nN6
	HFhBCyjUN1tAfBaBlS2UWpEau1dIWTR4vKrK0rYDK6Ap/lx4CRj8T/jTVvbSg2WvQUl4OCyTHPf
	GqlMybMhuaFfprSBR8jyFV9vn9jFE7IQYsjSXNzC+6WRCAK4hnW78Kh01m/Xn9QwwejTqITC/hN
	QQMNdHdFxw4VgWS6a53NQj45QvjdI6e3s409LPZ/OYYLQYEwu/ZT53oiWb92+fEI0YzMhrqs4DE
	ntQG6qnWnx/XO7SVOh2dSZ9ruJU1zpQuDD7g0jNKCvJE0xUkiCxwM3sajBDiVd94Dgri06hWV01
	93QySR3/I/mEMrtluOvISgX4zgI10ppvOXdeK65JEOY0ZpCDJe+oLupzyFC8IidkmTlOy9lcJmH
	kVbYbM3EB/w5FqVYNl2xwqUqIjMNabo0IzEWZVAKzA==
X-Received: by 2002:a05:651c:1443:b0:3b0:2810:8c63 with SMTP id 38308e7fff4ca-3bcde8d883dmr6234931fa.13.1797605044647;
        Fri, 18 Dec 2026 06:44:04 -0800 (PST)
Received: from thinkpad ([92.36.46.55])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20612081fa.20.2026.12.18.06.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:44:04 -0800 (PST)
From: Andrey Zakharov <dedemorow@gmail.com>
To: NicoleBarnes6102@outlook.com
Cc: brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kunit: string-stream: use "%s" format in string_stream_append()
Date: Fri, 18 Dec 2026 17:43:45 +0300
Message-ID: <20261218144345.33159-1-dedemorow@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DM5PR20MB213432FE4DEDF83C0E02F805D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB213432FE4DEDF83C0E02F805D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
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

Hi,

> --- a/lib/kunit/string-stream.c
> +++ b/lib/kunit/string-stream.c
> @@ -148,7 +148,7 @@ int string_stream_append(struct string_stream *stream,
>  	if (!other_content)
>  		return -ENOMEM;
>  
> -	ret = string_stream_add(stream, other_content);
> +	ret = string_stream_add(stream, "%s", other_content);
>  	kfree(other_content);
>  
>  	return ret;

I tried this on top of next-20261204 with KUnit (kunit.py with the
lib/kunit kunitconfig and its default arch, running the
string-stream-test suite).

With the patch applied, all 13 tests in the suite pass, including the new
string_stream_append_format_specifier_test.

With only the string-stream.c hunk reverted (the new test kept), the same
run hits "Kernel panic - not syncing: Segfault with no mm", and the call
trace includes string_stream_append_format_specifier_test(), so the test
does catch the problem.

What I did not check: other architectures or QEMU, and other callers of
string_stream_add().

One small question, in case I'm missing something: the From: line has
"lite luna" while the Signed-off-by line has "luna lite". Is that order
intended?

Thanks,
Andrey

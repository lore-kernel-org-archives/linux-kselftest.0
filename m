Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350459;
	b=Jhp16bo4MUrbZ0mPYnicHg50JRkWucoEEcRyf+ODfgbywPGbb6GRDtSV+06jPE3UsAQL
	 6rfI54x5hb+o1uTB1302SPH9NpFIZRDILJtGHUJNKJrIk+b7a5Ky2mYqb1r4uxvPWC9VB
	 4oW9nXBHOdhAa1vG942SrDvUJrxWscvrhF4R5cMY97CVDy3K6m6AduqTZreL5EdfIktHk
	 c5qa5dnZ2eIQdI9PABPlzCQU3WLXRxCQuUvWe/sOuhUY3rwll+YURT7j7oa8amBgHhnMl
	 eiBJRMaZjTFVHUMD/WFlQHXhQ1q8Zdh1hiFAj+R2h7q/RS9WmRw0oq9+IKHBpi8pYiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KQ+BU+jSUhWYIRHEw/SSBE+k+vSQEV51YBPJsrlo3fo=;
	b=GkpgvNPFMPZ9g8KTXzYZ/GGdRWdxZEis8zaXfpnblanyrcMf8DFidy+nNJA4Ze0OC4A4
	 fqaa5GdDGZP52HIKqhUkuShcYFEuuzTs2rQo51IhyP/57cc1l+EnimfvF6+jE2FMRx5HP
	 3w3Y65CkUew9due/KDP16QEhHXkKZMntOEnpOkk/ecKXzmFNad2LzybbUiEnG/WiLZxkc
	 auXKGyYCOHYq0PNf+VLIK68ZIoGyQFR6+El4NCg2RBKEz49lGz5v8ySjjO/ugO3vSWoUe
	 KuGFEAVcfTNes8ShsBDBBo98mY+aMu4Rzx777MOOvEz41ufS3EVorVtHSw8mlTQkMAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MXzHSnKD;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6FD606A321
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 16:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6FD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MXzHSnKD
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-55650fe1f0dso552103b6e.2
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 08:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797350457; x=1797955257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KQ+BU+jSUhWYIRHEw/SSBE+k+vSQEV51YBPJsrlo3fo=;
        b=MXzHSnKD1WsNWz4/De/MGw47mXk9QkXhrG3k14JfBMv9txea8uuRrtdnpperTKurcR
         9F/Etiuojpyrw6k+ERWJx7unyYujHOf3aenmbMvbDIFuNhHPhXQAt8WFkQK9vC5NikZo
         jei7LK080t6dpE0iVEWaNm/YkpUTUUcWAD55e/IF8zSo1sUjKl4uIR5RmACvJXXFy3OY
         tMfcIL3vXWYQu7dBqBiE70wAbCjHB81Zlc9Dup/+Ia6o0PhplAQ7013WbelEnywmDoUg
         ylEIIqRWAH2ReUatpI3kSowA8IMbyrby5CHSVEpNHe2EjAIXFKt+LhAmOMlZ1J11z1BT
         DRlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350457; x=1797955257;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KQ+BU+jSUhWYIRHEw/SSBE+k+vSQEV51YBPJsrlo3fo=;
        b=JcIe0zJeRCa3OjO4UZ+Ho0OSqg4agkGeho5miTl9sxUHwy49xlbjRFeFX9d98c1IEf
         s6Y6/PNJuom9jJ6QcZ3nCYzxVdlPWIybmuX0sBXeJh/4jOyaVPifH5Q8RCJuG0hJrZt8
         JoMt8JvFSzIQHl4OWoEMURX7tA/kLfEJrLfj6Y3LQcXthWjCoWW2cumyrczoMOKg7S5W
         hJtjUS5rgz1eFzc12YSifZ9QTjmB9CWovKWn4LAsiurl+XsjSXy4BkYios0UKID9GdVD
         Ord9vVvYLBA+13GZvwCVb75QnmOAfLLEE2c5WYaqp2nheBFeLtmc5eXMOBgSOuE6kE2T
         ZNcg==
X-Forwarded-Encrypted: i=1; AL+hErECj8xM2gdgbHpgi4zYGBii3rED4HoExDyYzWGE0JHGgDJvsQlFp+7DeafPNtUn2BXPvzQBpzRcuPr4PxYajxQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CrozrKV+4SeMN/Ebk1dZIUvlgYDxFQT7q6pvYt7sFa6ZDE63F
	WODYSqhlOF27aTfst0OLpaXFI8ILxwELM16bDXaWNKY0K+sykGv0XyD1IuDyiF6JFdzhPi63PaF
	dMcjLKhw=
X-Gm-Gg: AZFdTZeTmZpXrOj0Nizl8Mmf42p+GuVD/1ITOQqBSQnc5sbPmyjdtu9LQmqNv3bY+ma
	mRsDigKo1Q/lgnxhaRRa+ZQvlWb45rbqyhtzAoAbtV/GYMaaCT+yr83l0W7CCwfT1awrfICispu
	2sdMDoGWBRNbh4KHvydaLbxPVf9JwYBdkQarNenubIsT/c0BYFEHWrYqNEJP825RX7KMIlH+XfS
	+OEGHVomArXyKx3wMiR3IlBdr0kMaorld1o/nXy7dxxUNlQbfTvsKczNrJKZqtAPbjmQJY2fjmP
	yJ0LhRqaspHBGfkr0TCfdz9lMgSK1zkNRoLO3f9fq8tnJ+c7BohIKRvYsZjkwDlOx9iklNA9Vyp
	vskr7RGcRxv1moiw0U41C1mAsyLyCz1E7drP3/bm/w6SrASSQdhB0Vtvv84KiAB5qkAThSwfMO5
	CqRb2UpU07f9B6ciaamTsaaDGOy+C4OyTpY278ejzJ5RHhwrTlKcCh1U7M6pkrVBOVWGuGxu3v1
	rUMnDVQjp6XlmV7ZxgSagZeXY1YmGFdporXljgWM6UZGDY6HvFJom9titTY/jgxSKF/TzCjWyjJ
	aj+cbs/Ba2DVEzr4lPe2vyMJdl+43NnZ3GtnorUdZ2LTiiuWOQJjDQrFJ1PYRLkpQvD7gYYkWu/
	mzH3jgBvqgJMtrMM8k/wB4qv83Vlh1IYGo7BZMcxrbuq2oXg=
X-Received: by 2002:a05:6808:5395:b0:4d6:90d3:e183 with SMTP id 5614622812f47-57fedd409aamr9774695b6e.44.1797350457084;
        Tue, 15 Dec 2026 08:00:57 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm1494568b6e.12.2026.12.15.08.00.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:00:55 -0800 (PST)
Message-ID: <90b914fa-663f-4e37-a318-0e4cb027cd59@kernel.dk>
Date: Tue, 15 Dec 2026 09:00:54 -0700
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: brauner@kernel.org, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 3:19 AM, Bradley Morgan wrote:
> Thank you, so so so sooo much for trying my series and deciding io_uring
> should be the home, I have one short question tho, what about rusage? Have
> you tested/accounted for that? Since it seems you've got a better rig(s)
> then me :)

It supports rusage, but if you want that with your waitid with
multishot, you need to use provided buffers for it to have a space to
attach it. multishot works with a CQE32/CQE_MIXED ring as well, but then
you don't get rusage. So yes, it's all there.

-- 
Jens Axboe

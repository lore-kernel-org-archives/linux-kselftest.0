Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851919;
	b=JNmhCwIstf8KLr4Q6KyUrt0ek6DsgfAEgJE8RrSXo+8yOVkCUfdIeIX8YV4bWpBEOKta
	 gFVHWyupZ1k1v/0Gk6hdYDZU2zRAdsdOjsZ9RlSR00GrRLIPbaGBBFSKvuuBj1X7eUvfn
	 2PBdEhmiShcFc8CF1qQtgAbGJXr5QypM2FHQHySLQl3vN3xdgVMLwL1QgL9N1GIUqq8QI
	 y4GIX7WMKk4R1xt8YOT8jWKRA3PTIRp7VjgNbpzhmE0+H2Jw8x67mgnfIiBIMrx67rUFh
	 +Vw6rJPMGMDNTir+zBZjkUy2A/UBoIUivgTLNOZv6dTE6u+M+pbRRuQTrB5zbHPAPSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=0tT8oO/h4BAHsIQY+x+60decQDfWAs7INer1ktyfiC8=;
	b=wpBToXzOIyqUSAaEO035xxQlAI/wAnkqD2ambvTfSeB3/1478p9aRAClOZfgFy2+qPYZ
	 yZwHf4W70N/qIKPo0utNi8RuEPoooqHw82a4l4Y1RMJtD6m4/H4bjplzqQPnUK3GV1A5N
	 GiRN4eYlbVrODMOux5BQShy1kYk1OVxK1S624lQxHm4KQsfgtucTgD7vSTPX0xyWhFbXR
	 TbO7foMOAmf4YinVfgZ4m33mYyM5nTSDcA5U3QRwvvZ7Td4HmXP7yvtExLsfEQdRNar6A
	 SfYmc9i1+oJl2/hnQ6yAFdPRapDObDxEjqFEkrxRhfVGxWmk0rHD4PJ+j35hcvhS9MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b="AsytV/oH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B4D606A31A
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 11:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AsytV/oH
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-680b930cf8aso3873940d50.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 03:18:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797851918; cv=none;
        d=google.com; s=arc-20260327;
        b=X/UHr+WpjZhndhvIV53J0aoJrK1PUC48TFMzhEztorCxQtKVWM342bMr+K0jeJg2A8
         jnTK14R6nJkMne/ifQLj8wdtZeqRk4m8AswVuw65lCcbO36awwshPSbAP0nHHjCebN+K
         ifEORL68JIeEuB/g4KoQNksCmL7OiV2uUvj4eLLCoj5YLWqqztQpPlwFTi3RZJiCOlP7
         lBTvAFSBk7YkM9R8YYA+KahwMLwiH4LYXiDO2esgYoAWXonuAo6bP/vnGJKGAxau9b7G
         N+Xnk/vYIltlqOMRdvn84tKnqR7pVZzyXFj7jZ5dPjWe30apDudhZ/I9Gfz02EaBl88K
         TioQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=0tT8oO/h4BAHsIQY+x+60decQDfWAs7INer1ktyfiC8=;
        fh=hXiu+KwssjZ9UCL2lQlfyD7F+Z2lJD7ZqNF8hrgtkSc=;
        b=gPC4+PlTlM/yo+rUkargpp9LyhktHcff/XEB9l+2Lcj421Ua7zCYjBASDWKNhYJrc9
         kQIT7uVm0Webt2c1eRAPJGXsf7OdlIRgFLCAzkTfx3M/9RjLVSMLwAvLWbt6a4S7Fx3E
         3eDBGF9ri4yzDSh7tHG0ZNirgVaye5dIrdKI5NaTQ5XcxO/YYgxHAFunTk4sseehXuFe
         6YQWwPwfxslTGjY/P/OwtA+mlK1OCAtfuH8LncF5oyZ/v2Q+vxUOfMNU9u+RmNH9fsXU
         1iOdaaj/mS260GonrPUhLCmPSnXiJ8jUDEdHWZWyQtPHjrmkXvSedjC8a6C0XJgsDjsm
         o7mQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797851918; x=1798456718; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0tT8oO/h4BAHsIQY+x+60decQDfWAs7INer1ktyfiC8=;
        b=AsytV/oHJ8AVlXSC+tE22qRpYpnJ0Ycto32aQGunLkqoxWqSQG7kxmhKBJwaLvHsmS
         XIVB3p25m0mWAilnVdNh9jB9GCicAJdUpQYm9wyM7XfJZgoZjWQFbNR396HnjPBrbvZX
         jDlpOv2j0og4Q3aDRFPnW3n34tepFQUZOXmeQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851918; x=1798456718;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0tT8oO/h4BAHsIQY+x+60decQDfWAs7INer1ktyfiC8=;
        b=Ccf5cj+vQUEnvTBWQmZkIbWuTUoskCB7wLwcy5uYPoEWrS2CjYfsQ20e0RCMGgTZe2
         jTG9z8QUxoQOSjP79toIok6loy3wbQrX7pt8FZbjCR2tYhTeUN9pwlEKxPiMbAv2Uvye
         Sduiaj+Vx/zQVO2hzIXpHnqtJ8F+eTg4nY+LNA6T164gXyvlkAC+Q5T0sfokuq4EvJsm
         nZhzGWE5aNI1Mk3slja3Dxh3tNART06B+oxdjBWwiBf5uvG1BVdx8gkCR7dOwmK/nuNA
         NfUMOnMn1Y6vrZH19wouBPUvtRAvvYQyXg3WieYKPrh7bM0PJf6g+CrqK/hkvwKze8Z3
         CupA==
X-Forwarded-Encrypted: i=1; AL+hErH/cUsV0aEiJG31bZQMsVLyCiwgPFMX46/OKF691/Js5RFtGJJJGgrc/Ea3/9gZoW2MsovIssDiPdNHJ3gehtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ5WDOYhoFGvAgRYkt2JGMB3zpLIipySbsMUhDWQAqalgpUAQs
	5z8BJ+rxwQxuGeKozOFQ/+HhhlHx4iKtqtmOjd7ZYYXSh5gsNQkkdUbDo2XskgiovI1pZFokhNB
	5qMyeiMe4TpLcdPqJWxmM+KDX8+SsUbE5dTrRenQI9byXg7uHvFVTn1s=
X-Gm-Gg: AZFdTZdZNAkbmzeVxjNol02GzcKm/FPQdt+qJAa0a7gWYW0ywaDQWBiDQIOm0JUIGKk
	vcjKy/4okS/WCjWjupaBCsnm84FX5Gvh2mtb2bgLehhiAjvJA4FOhqprp7uhFfkxj0dnVy5U56e
	AlidgjL+B5qynP5zaO2abLCuw4Ml6PV2TsQ6Ql2ud5EjyOcOtH7FbKg4RczjiSD0bkPoP8umlBX
	MIcK0Xxjj7lkhjS+Y0NqE9mOwbmAc7vkRoSvcpCDOY3ql+4L62PmpLYdGk7K4vwaaIHYSS58jWX
	v3BtM/c2+MZInYoBw0+AReJzZ04PtihJcYaGFUghBh5650uOG46Xvez8lsitPgrdjtF2d3stIuR
	qE3UbamN/w3lL0S9yBOopYuXwjg3Md+/9ZcDgKo6zNrzbDBPR66IL7+Hnhr4czeJkHNHun6k0EO
	Sn69plVuDkfpNpoZjSrC/f/JCdk9PqS3IBuIziNmCaQR7MgZQkF5d7X58UsTru4U7DfDMd8Udxn
	KM3qqESYswoTad/gX9hlsMf7+BnpacTXUBVWGgzSRstuJl+VX+CVEVMCw==
X-Received: by 2002:a05:690e:d55:b0:680:95b2:887a with SMTP id
 956f58d0204a3-681d9ed4720mr1918213d50.53.1797851917735; Mon, 21 Dec 2026
 03:18:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 03:18:37 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 06:18:27 -0500
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 21 Dec 2026 03:18:01 -0800
In-Reply-To: <179783012988.3147.8266209281648507340@kernel.org>
References: <20261217-tls-peek-rmem-v9-1-26f5a9307f28@certik.com> <179783012988.3147.8266209281648507340@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 21 Dec 2026 03:18:37 -0800
X-Gm-Features: Aa3M54olTnThLwVLDQWugTSZEBelT_-jhffeHFR8XJQ-f7O1F4ibmX_femv4LVM
Message-ID: <CAFaZ9epgHsAFpx4ABjLny8WjwK6kMbL77_WEwx-uyTHjCCwODQ@mail.gmail.com>
Subject: Re: [PATCH net v9] tls: charge decrypted records held on rx_list to
 the socket
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org, 
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com, 
	kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, matttbe@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 05:15:29 +0000, Sashiko AI review wrote:
> - [Medium] A blocking recv(MSG_PEEK|MSG_WAITALL) on a kTLS socket can now
>   return fewer bytes than requested with no signal, error, EOF, record-...
> - [Medium] The new window-stall exit in tls_rx_rec_wait()
>   (net/tls/tls_sw.c:1173-1179) returns -EAGAIN even on a blocking socket...

Both are right, thanks. v10 only returns a short blocking peek when the
retained plaintext is near sk_rcvbuf, and it asks TCP to reopen an
exhausted window first. A repeated bounded peek now copies its prefix
and then sleeps until new data, a bigger buffer, a timeout or a signal,
so it no longer spins. The bound exit is no longer -EAGAIN, so an async
decrypt error or the decrypted bytes come back first. The two Lows are
fixed as well:

https://lore.kernel.org/r/20261221-tls-peek-rmem-v10-1-8536984c0308@certik.com

pw-bot: cr

Best,
Dickson

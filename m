Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483480;
	b=iiiZj7JxM4dZraPNheoYJNMzkprMeb+9X9uv2OLVsoBQ5sAFGjO7ZMd6LTVH+Wf9b5gX
	 fyHctzm3lDlklrkO96HkOQiBx/on3JAYCri3gszGj+POrhCH7kmgo7I/+w7yR2++GxIDs
	 j0fdOfR4ZgOy2EMCsJTDeiY/LBlhDlN6NTeUyOzo47FcOZoIrj3uwA1nTzIMZ7NZVlsWq
	 iUCM8e9vDMv+apXdbbIDXkFrWDbXGJFHJBpIl8M2lR0zsmIvQltTX8gqhgnCJTG01gcCc
	 nozIRXbecZaIaAMD5xMluLTSh8yxd6jH4ZB+DlE71sCZ+AJ9Xc1xtcXCbLH5UA9Kd2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=5bJrtNQwjGGY9tA1pe0TjDaY0K9Kjg797ItUOAq6qGk=;
	b=w2qXGGaP5SVtHVyv3NyrWzEP6h6/NlGq2aPGS1peWgcsqTFrYljUjDvevBCDR8foL167
	 9sn2ZE3Jvrsw1MsMCVGyswp42bbvBCIbzGIAsCB/Zcp4Iv/HiTOghkrhEt7eftWURefxh
	 v3AhNvPGEQ0V/patEpif6UH5XslXfxSUKDVGke52CP6H00E2Qy//2yascoGetuueVejeo
	 B8uRQBWBtdAMNdFqdARmKUIzx8Rqr67dtBWmo+1+OfEdrCskPg/Z/bke4ee9CkqqkmpuV
	 rpgvCfwiXclW7mfwcBVGT+cRuHYm/9szLDew4PKZj6xlXyUnpW1F0NFBag94eE7LokQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20840606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 04:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20840606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da62357acso308389d50.0
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 20:57:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483469; cv=none;
        d=google.com; s=arc-20260327;
        b=SpRRSGXhJiHXJAGEKsZdlthnLw8U3dSRFDLoYdW103YwQ4VU3b62IW7XCk7MQ9cD5P
         npNYrnCb7OdRP68yk5N2J2kR6pk7C/w0divlHt3Gt6nnsj0k87BGxhDtXaUaK3ZjRAb7
         2pGqdF1cYcsWDJd3I7E5B8wRH4AeO9GV5GstHhGlWCVPD8/GyLMnVbTazOZ/sdm7GBxx
         MgbVTwzCTOcSWNJgJdOWc1D+bGChJO7RlpErBtlWt8vqbOoZXXtQhDUBcmC+DEWwPt14
         xCg+Uch+lJsGNZQUjywJqNQH+ho70lbbu1d+BR9tCpV0CTI7EtLjTQJtlIuJX8XyV9lY
         ZqlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=5bJrtNQwjGGY9tA1pe0TjDaY0K9Kjg797ItUOAq6qGk=;
        fh=Qb2wOraFm2bCoqxmK3UkphjMAb2p69J7XRqmRBk0bQs=;
        b=ERW58icWlpnYkiNpe1ZveDpEioM0PEAbbXZLrmEWMmHwoorRX5JA4aPWHGMin3Ka3C
         AWz7LgJr6GuwQ5a7TzM5nVYnQYrrnfz06i/kSltKYhzW3OCyYLIQtSxOtWHsIheHe4PH
         JQaNEHAXVE8Y8zp8gU36bLYvQJeKgmFssx+kuXuuX45tDftWfXnSICRgJl9XI1jFplBB
         1JiRfy8PT1xR0+VOsf2wbY+RI1SYvMKnooXAlZGfZ+crVm/l7/moLPpfk0v8Q5i00u6i
         mm7vJyU5Vw5Q90ROSnV2i18KgyyfOy/zntnmlvjr0mzCy68rrI+SmgiyJs1TnQe9SR1R
         7ROA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797483469; x=1798088269; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5bJrtNQwjGGY9tA1pe0TjDaY0K9Kjg797ItUOAq6qGk=;
        b=U8VLni9/nEcJd3z5IcThUg0EyoHWgk8i4GL3ei4nzN/Ku3lnk7GOEuE7EGgHaPDcz1
         ATq/U8YrGwYc5Sq2BewBF48F2wQNrkIHY3ud07tzsU1E8CzYjS4tdNVZUjz+zivUyPUg
         /zbaMl+e9OwicDFckTTL9+ZTj+u5GoZb4gIr8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483469; x=1798088269;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5bJrtNQwjGGY9tA1pe0TjDaY0K9Kjg797ItUOAq6qGk=;
        b=X1RE200VoaEIL/YFBM6gvn2RVxUN2yu2PO11ssTJB4KsL/t0IVOKjJDOhx1+GIBh5W
         IUc5HqQg+YXMY5C6dCRTPDdE6Si7IBdVH0HGf1ZPoDKOZwLPB1KcOtDRPmql/SXjElrX
         oLD2kuHe6HBOuqX9QxjGlw7IUvZoL6WxMmxMbToWmFAavcDsRX29YisdEYlSFodvZQcD
         yvkgnK4N/UkNSUm0L8B/H2qxkM7wb39ySWQPeLghR7IwAair8D9wjo4BLSeQ9SFWJhWF
         aLr2itdhV4ZsJCi3pmpaCahtBodi1CyxxRUPMm7wVMgt+5n/Hj6q9ahjjBNkJY2cc5IY
         LSjg==
X-Forwarded-Encrypted: i=1; AL+hErGBhu0N4LExwB8LfkCRHL3SzbFMi//evYdpq0CJ2xCW2gotwzj56TxEQQ5wwujnAdaHKZyODUdvXZKBIh8Vec4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYDmALj7QqKHxolvnCZVmXBl4s/9zVOV5ol3lWrsugc6s+ZI9j
	yj8vE+X6ePAyo8lahkbG5zZRosmmtsljNUU4akca9U3bSw66uyHhodZDqmqoYV1Un7xjEWW5V66
	/Zc9iyg+LBV953Eh4U+kWdAJnCSBvouhxQj7RGXbeag==
X-Gm-Gg: AZFdTZfWJ/koWfF3CdIBvifpZSpKelGLSAJiVuRNNQYyW6ARwvSMH/MRuEuEE6h52e1
	vrlJgQ7RFve5QVewkGoF7R9QWJEEGExT+3+FKoOhfNYA9N73K4Zs618y88zb+3yt7S4jxZyQ54J
	Stx0vom6qbvxaEvJS3ild1Gj6LQ3OSZlmQJsA1KmMEAMpGMwt3St8o3ZpWmefRhQkryJdjWpYL9
	ajQoDuLYg+xzEY44byjebgSqi1p5d3uXsI/kriSJd/VKnq8qoeX+4nbdNYzKv8o4SnPEh1+1Q3G
	9r9VijAuDJxz05K6XusqPLQNI9rPU/njQXgvA3yQ+Th+7gsm/iasjFtXx/nkctkUcm94UEV7pVc
	OHTV6bSRFvZbo4VuKvpHF/ElcJQ12UZ9uxG9iLuudf0MUNBySRIidLKJfRyibGRRtTxG54gmYuq
	Bw9diQBFwFUu4JdQVZhpaFcT4id03NKGhwABKoAztIX5PYGMc+LoZD0HTTsfdQJOeQGWTcs0E0T
	N2xBlizOA+vd5Y0kdVMO2Lw2qK1OCTSBj19MI7f9CDarPMJBKQIv/YzUaFDTofi199zvNPkEuEs
	RXzp
X-Received: by 2002:a05:690e:d55:b0:67d:babd:b80c with SMTP id
 956f58d0204a3-680bd5aa98bmr221292d50.67.1797483466059; Wed, 16 Dec 2026
 20:57:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 23:57:45 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 20:57:39 -0800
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
 Wed, 16 Dec 2026 23:57:18 -0500
In-Reply-To: <179745038584.3136.12556123796969018497@kernel.org>
References: <20261215-tls-peek-rmem-v7-1-3d3de3e690c7@certik.com> <179745038584.3136.12556123796969018497@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Wed, 16 Dec 2026 23:57:45 -0500
X-Gm-Features: Aa3M54qeZZ29sewGMg2QftCIRiODG1yGNCoT_MiONc0tMsBgx9SXzL0kwjn1Ybk
Message-ID: <CAFaZ9eok+tTjs7oggcpxY+cRr2sKU6zhcryEtyS49tyR6OanzA@mail.gmail.com>
Subject: Re: [PATCH net v7] tls: charge decrypted records held on rx_list to
 the socket
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org, 
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com, 
	kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, matttbe@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 19:46:25 +0000, Sashiko wrote:
> - [Medium] The patch adds tls_rx_window_stalled() in net/tls/tls_sw.c as
>   a private copy of the zero-window decision in __tcp_select_window()
> - [Medium] tls: tls_sw_recvmsg() checks window stall before flushing
>   backlog or rcvq

Thanks, both were right.

tls_rx_window_stalled() is gone in v9. tls_rx_rec_wait() now checks
TCP's current offered window after sk_flush_backlog() and
tls_strp_check_rcv(), so a record already queued locally wins. It no
longer copies or calls TCP's window selector. If TCP later advertises
a zero window while the reader waits, a TCP ULP callback wakes that
reader for a locked recheck.

v9: https://lore.kernel.org/r/20261217-tls-peek-rmem-v9-1-26f5a9307f28@certik.com

pw-bot: cr

Best,
Dickson

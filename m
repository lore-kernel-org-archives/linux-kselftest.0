Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611040;
	b=NRH42ckZDeO0YQaA5ojK8UrL4ANRZ8OtLOPxgV70OwXu0+JIEQuYDinLZCMiTvi7+QJZ
	 fFrbTng/3M+v6//Oo8hWTf2VUpmkTLj/SzfHCkbFAE+D53lLnY7rRsd/8hWCXoYWp96XK
	 5gR4dJ28Sk/H3r+eP3r6e8S4DJbySIfOjtjyH8XPlui/urpG6Cj24KqJNjQJcyn4M+oAi
	 m2UcM6FtteXBowSNj9tCxpws8QEsdt+41ak6PvSpAaEC9lnVJsFa4lcii4ud+bKVKXRjo
	 QJU3jHHDOqRvxRLbKAqRD6xP1LEhU+GmWFQfQOAxqN3QxKV+GFqralcKwg37VsMZJwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
	b=Jml3xPLzqVXlNXhGss579ESCHI+BuEQ5g5F2wNRy/T50KZXqwDmZK2/hncVjaYvTfiSj
	 vV6pQnHhj8QsSPDRqJglI102CIPXr5budgfVnwvyV2DSI5TXrReRPEa0B/7uyE6mZPGXH
	 3yn1cnRphD07jeNCxyooaNS+4M6h6L0nGoelRA97TkQ74E3fBRr1om86PFWOi+zco+eZk
	 mqS3gbV1bqAWCODVA4KHbqQ3UWXyzAITtqm4fC00iFSfoS5eNXtFoKuc8dZKRZ4hTTPA/
	 BIUJ5omkjN76Mj2j6bHt10wkQ066W3xekoG1wqoUbxZSqrgM5OMl5srxa7ae25Hu8BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L8WDMOE/";
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B191606A6A1
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 16:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B191606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8WDMOE/
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so507235e0c.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 08:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611030; x=1798215830; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
        b=L8WDMOE/2xt2WYW+WAQZLdHNmgVtdvNEJb5ISm0Kjs+2pwoautqRXbelsoSlIl4iTl
         efPwbiROk7fDC8mv21Jz04203ClLSSEOUNNysiI5SAY0CRz5HkqANVQBXx7nM4Q0RXny
         2iXRCfSUSF6iM5a4PLPYUr0PLYbISXH2V+jBBpbugj3HQ5VY8+eJHZo6QYkob3YMj0RI
         h3EUmjPHrBAvlfZeBg604mpoGqOEOBNKVGBJKNPPjvu4ztXrQUGwrgBI59AJFv9+t2Zx
         MJOwsLEMQEqfcUhXD41iDUuONx6E3fxiA+dT18lnApZAsyWBi8VKkK63057jgukD2x99
         Mucw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611030; x=1798215830;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
        b=XWXc7yuegqT7mhpnHTQP5frL02KrmGJOViG72NTurapUc5UARzFqe6+eUDL8FSLq/8
         ITrenyIHQxMC8k1MijUTFcXQ78ddU2/21Nnk/T7qHp0fUekHzZOOOmObfzV3eFTVagPo
         g8PPtiuqhiJfuNBGFSfXl1Trc/wM0zviXuvSG8FqbJ4gs5OLIAd4fuYOwCYeHjlsR4Ya
         SAkWbxGm15B2PVSIO5uBJtI9wN6dIavsIbCC+KqR9oa2bu3yMRM94en8XhCX+oW0b6Kj
         nYK7Pt3QdsclDPty3EuRDj1V86qi0C5+kFiYb5l5pDE5Svp6e83haAL7c/DsupYucD0c
         3ZMQ==
X-Forwarded-Encrypted: i=1; AL+hErE0bdg9MATk42XGKljIsBmWwjN2DRhtvic8StITU2gs2X56g2v0jtpR81pCvkGG63O/eJZQWVHXWwehZ+xSMi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL5k0O3dxiOsffpRZlxHL7icG0RJ+kkvyo/Sd89IjRViOeNyGg
	2Ly884cVnFYUnxT5qaf14HjgdQfaNeJ56pvup7zPe0RBd6uGTcIqU3AN
X-Gm-Gg: AZFdTZeF6P+Moy+zYT9EJ5oHlGFSlM2dG3otyd7pp8DAXSu3Fy2IlnpzJoYoD8HImdF
	YpL6NGvT9xxnVpEhW7oWpCg47eKdPuop3XdPe8ruec4XNyyzw88lJJdsNKSxFKP8JP5A23GkDhT
	myq4zlhZbb3RmSBa/ynwJ6rV4/BVALkoKndt1C8EEX3316r8oZ+JbuVXPMl39szGsnwCWQeMwrf
	x77TDyEbw5kBuMQIR1PKc6ExTISNk7Yd/gwTtM/DSy0XL/wyt2q59rm6hsiMq9v4x1wOoMtLdjK
	ONVst9EY3Bq4KLA5Eq330jHX1U05/qkjOQYlpNxkE/IOzkY/GzmoCQFW30lyHcSnov2jY4kw1Cr
	Gzntwo1Jodw311ZLQ+BlRrYSyB5Jsepg/dTGFvyjTgyDml+xeLjbBnB72vD5tT4rd6l00nMjVtc
	zgTx0224gwvGVuHguhXvPETKOAvFMQSKcxwl5T5M5HyiZHczVk1vElw6ZrdTVlVG9kWULywruX6
	N6mUeLQfNfKDUet32TD9K+J14IBzi3iMJmoVyr2gleKUuOBrNXgDwwlCQ8fqglarxb2fHVHSMIu
	EKspww34xT+fLQ81gTeBGn7xuscf932AMcUk0DnpqlbVAzHbYQmjf4Q1ivSIvyLXiASZJFRiJr3
	ORmyz9cUzaJQLAB/NPZ9+PybCAW4936UI+2FmPBSRJ+Op5yXu1dA/Jhs=
X-Received: by 2002:a05:6122:1286:b0:5f1:c972:5f4e with SMTP id 71dfb90a1353d-5f1c9725f51mr1168117e0c.23.1797611029794;
        Fri, 18 Dec 2026 08:23:49 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1cc2e90a3sm704864e0c.0.2026.12.18.08.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:23:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 08:23:47 -0800
Message-Id: <DNNZXDNUC1BF.HHNHER7BQFBM@gmail.com>
Cc: <kernel-team@android.com>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <bpf@vger.kernel.org>, <linux-modules@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH v5 0/8] kallsyms: Add KALLSYMS_QUERY_BY_NAME and
 KALLSYMS_QUERY_BY_ADDR ioctls
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Christian Brauner" <brauner@kernel.org>, "Jonathan Corbet"
 <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Daniel Gomez" <da.gomez@kernel.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, "Samuel Wu"
 <wusamuel@google.com>
In-Reply-To: <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
References: <20261211013215.2443888-10-wusamuel@google.com> <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 18, 2026 at 11:14 AM Christian Brauner <brauner@kernel.org> wrote:
> [3/8] bpf: Add bpf_kallsyms_query_name()
>       https://git.kernel.org/vfs/vfs/c/be3b1d4466a6

FYI there is a conflict with Emil's
commit eb7f20bd44b7 ("bpf: Speed up kallsyms dumps") in bpf-next.
It's one trivial hunk in include/linux/filter.h.

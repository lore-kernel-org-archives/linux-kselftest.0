Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796858081;
	b=YKJOUef0RXDVJANo9XIrX8tBXQs6mujnGQ66N1sjwVlqzcAxNbA4YkyysrD5JRGcsHDu
	 /ELm38qxQ5OYK6N7vcLk5wZP1eSGZ70hM4XVZ18B2ACxFWcNhE56TBZ93qRZCvxX6nrTM
	 ljYjdgSaF+EVnL6tx7fxoFNPPNVUXDHmQD41CQFWy7+cjXAtDe1NykJUmYftq27zdROz3
	 I+1QCesA8cQlPiHmXZG0PpBVBiUYYTASXydyzJKKDVfOWvtPz5qoL7YSoMjqX03EE0aMp
	 NzzGX5PuLCL+q/2sQtYucBM8Wy3UzFXf/EsdONYNuLi2vBCQN0iuzdCqwF1EANwtCNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
	b=RNDBWw1YdDZkqNQ/qMo0E4u1+ExGgUwZwuBQkfmD+OCWaQEHPuP6upVGXgOfUt53FgYw
	 JS1sD9dcn6+APJ32Sm6pdhJFW3ISTKkfvpU6q7aLe/9MROAHFDEnRlsa5R2MEcV39ZDa8
	 qxjoutcG19QtWEiDWG5KbLeD8l65Lv8du/6B0MaFwGsWtd2y0HWh5X9NP9uD+j1xM+qYO
	 vp5AzfsaKG9lCpceIK1PBPnxbEx+ZjL0c5toaO548FGfIwJeq4eQc7b+Ze/xQI9IWEw7e
	 ZpVsCuv4T8fNZ1K35tEq4bjaUTfpykk6Wt0pF4SjdgcnK3s1bjbMyz4OsXjWFA+XX7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f;
	arc=fail smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E18606A323
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 23:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E18606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so27284f8f.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 15:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796858079; cv=none;
        d=google.com; s=arc-20260327;
        b=LBzpy8PL3FsCaXWNBoyFIHuD9anfBIsyyRv2jEki4sANxl60xciwK4jjpm2qIoQ6zH
         rKDI0Wp96kMSwfl2Sm9JIAu0N3DS2rXcnfAk+7LxshQnsPO+DQ+XFuVYd0J+P5T1+R+h
         /Qm23d+uIEf0HBa6iYOCiBLEs+DHk1aER1pZlQPO6+rAy8srvfuaa0fzaJgqXjbE/fqA
         nJLarjVY/j66F6sJwN/wPX4KbtBKdnEVAMUrrJMPMYZ4HtkAOFvrmqBb/cjjvb8Ls6b/
         jLzaWhgvhqdGZp3DPu380jL8jCaDjEpQnKBYAIDhuGLV/p0FK5oLuiEVUFVZt/IzLPEx
         DT+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        fh=Oq8pIn76MwXGMRLa2C/veeApQ25AkKZsOiTFCQ8S2zk=;
        b=WsjdHoZ0hNiwjfrDkuMJopL9rrTFTDtBXjg1JbPqLDNhsWlImbRp2+myNFs3VY923U
         cUd46ZTY6sFCoXWA1jx3gtuXqe7SM/1dyeuYKAP0BQZ6bTb0CgxjeJoSbpVtriLbSJQ8
         BK1zvPmcuthqDkNZ1WseFT4ZiILnS/ydfEi5KRICAWD8B53HkI0BAGCu1V73/IFd+5ah
         pOhM6TXXxWVG79ra35/ffAD2jzSO8nWJMVRan1qTCThANndQYZSi9Wp23wdT2IxGhEr0
         /tMKqg+svGQXN1xp3QAlD9LZML+A7IjFIdgoQllxlt9jrKNR5K/MVAq+4Pqz8SnNNJcM
         JJNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858079; x=1797462879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=IsQnFh4fgYmw4GEqzbBlDtgPuDQnP4gSCh/7PUYeLapjTX1XSESN/dBXBD3cqe7KK3
         EHjCw0B94IDr0aOCPc2aesNGouoeTgdt9WIs1e2JeS+BHOqpnWnmoogG6EcW3pr3gDxw
         AO01I2HJ10o2oBTHgbaQNADRUZBehFNuADLYLX8tEkjlPDE2UBx00l65pX4HzWYkIVj+
         49rPmHHWnC+Jg4ookbu4selYOjzgUMcMPuirUaKHLJ/RRaXyyyEIM/303u7rNh8Q9Czz
         jS2NQKkUHobY1kvPe+HF9O4ldRxKkyhJzbfoIiTNfXCpNOwlrJJF9IgsyV+C2CPQiL/l
         tGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858079; x=1797462879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=Cfgnf/xirgS0YJM3/I3c4DGISJo+6axzEjVPRCwxwHaZj8g5ozYr7YfY9LRsT0A+/B
         TBy7PllIYbyHxM4XcL+y2w3H+uCLBi8tZ5R+Yuo2K5zAE/H+RKh+vQdHStzFvr2aUlvA
         SdwsLLNGK9pNCRC55IGWrFaMRnOF7KNbxA8Okjw2yrrexbTJDujETGrHlAuxTZdYrbNo
         7PYkOHaVAWcDO+TfNFMr54KRAV18olTjWj1g7Qq80UAuuqHO2D0LQ/bWMTEnvL9WlBRw
         14sul5xyJD/TEJPjDRwD7TFJ/N8+uw9FJWR8SWhgh731x/QWiDQ3h3Lf3hoXzuxaRhR5
         Ca5Q==
X-Forwarded-Encrypted: i=1; AL+hErFmZxxQ2jyC8tpJpvvvwGJqToRn6mElNZ1oSx+UXeWvXVXKksNtroYXEVKmbchDhPiofnlJDcjUQjBWV0KZzxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH42Ug2D0gAglXBVtWj+rHQ/3iv1YIxcoH5E7r4uIeQcahONZdZ
	chHD/kzfizcvJmonoqQeqSI5d81DkEpoebHRFri404RfEBYWjEZi3dEHYqZEuXS9wMPxYT+X3pF
	0X59GEkD6kRVZ6A8PNUDzS00SluneLxM=
X-Gm-Gg: AZFdTZf9OoluY/0hnuv8tR2aF8GYBWXh7rO2RQg7bnjK2oICkWbW8PjPf/WuH9RCQwd
	NlBRbUt50njWK6nM6ueHrLvGDXEUVGb+yiGbUX/EN4KO8AcBhTmDFJAA2FDuy0Sgo7nOkLH41VZ
	ACA9FVgPU4A7FcjpVJUUFeKmoQvShJVqLs0+UPkFT/fepbaQ/7EF/WP+lc6TADevojTJcMOyYKj
	f4VUaxtP6sUvZvQ8hSyIgTK+c9doHRQ0kX4aCZy2dLMtcfBv3Fap++jkkfhyaasJ7S69DOtKITy
	neKLZD/Mz5JGy8l0QkLXnImqzEqT0fWeaIxTs66GIi1JAmAzEKtUwDCLEWdKi1h586FXqk2NBFr
	fuY0byKvQLBwOhbJFy9dy/EHvIeOHai1fz76/07J0wjujcZJLkzyOHHJcUA2wU2IlW1X2G7JAdy
	AHHbWUzbxqVkVT9/wvTwphpu09XpCN/ySX+IOw0TY=
X-Received: by 2002:a05:6000:3106:b0:4a6:a5f0:be41 with SMTP id
 ffacd0b85a97d-4e04a82cc13mr6640890f8f.54.1796858078930; Wed, 09 Dec 2026
 15:14:38 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
In-Reply-To: <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 15:14:27 -0800
X-Gm-Features: Aa3M54pYp2FMtLyGNC2mWNdFX6kh5z4cPmZmedsrUlsJKQxy6A8NHh7vt2ds3y8
Message-ID: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracl=
e.com> wrote:
> > Since this extra BTF data is not expected to be frequently used, we nee=
d
> > a way to have it enabled without costing much system memory. We use the
> > same tristate approach as was introduced for BTF inline call site info:
> > a new "vmlinux.global" sysfs file is created. The data itself can be
> > built-in, or built as a module which is loaded on demand.
>
> Let's put the VARs into .BTF.inline instead.

two different data sets for two different use cases, is it really a
good idea to lump them together? I'm trying to understand what's the
really disadvantage to separate vmlinux.global set of BTFs, and I
don't see much. why not?

> vmlinux.inline is loaded on demand already.
> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> The kernel code doesn't change, and the next kind of debug info can go
> there too.
>
> Also drop DATASECs. kallsyms has the addresses.
> Without the offsets there is nothing to dedup, nothing overlaps, and
> kallsyms can stay where it is.
>

for static globals name is not unique, so having offset/address would
allow to disambiguate them, no?

> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> renamed. The diff doesn't do that.
>
> It replaces the whole series:
>

[...]

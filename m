Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013665;
	b=BDnX0eplCP2ciXxbpqsbXcIMFOH70OJhnpViEul080PFby2R8epZO5vpvgAGaE0dvexE
	 E7T6OJ4lJ04xx1Yicmc+P7c9X1eEEJoeTAZ1YrHXRLHzWRDcODRyo6goaqyL23B9nWzBT
	 vbtPax7B3jQ6HpLXA27ARNNFzmBbpk/XJjDT8tnYHRezpTfwiq/xwBX2ZtGwZUb3lDKZb
	 YjrI4+BP2jIlq3LscGw2R43pbyQ7RqXd8K7X8XGGvUvjU9ecWURul0d3EFJFQets76iMk
	 U/APNsMci32Ug8Ix51OREndSPCVopLttDd/eKUmqXCAw6ZvMq2KG+vuGn/A3ExSaEbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
	b=IIkM9reQpG0gCERLIFyq0UvYR7Wm04v1qZWGxS5+xixaYp9FlMxgpqXwQCOvn9Kx+W+W
	 FcgqoZfGDTa++53pUJ9wrCj3YSFaWlFVhQ+GILKRkxBaG9M0iaFJUL7St/Fc1LIbM6uUz
	 cK37U0hDY0y+2u1t4pyiEoQsGXHefYvpbZnx/I0oRWhNm4AJopTqiPS4Qmb7QbvoGntjj
	 p5WqRKd9jXj3KYJiMnid5PpwwdbTFzjKbzKx/BFawmByhRP9tH5T1lY6t7ADdgEDWWljX
	 QemwpKjXJR4nRQWnf36b+sdxHz/M0R6d0WDsLTgy1PA9bWd63Iry/vwRnZaKAnvrQvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scS1LXpI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54608606A327
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 18:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54608606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scS1LXpI
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so7404605e9.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013664; cv=none;
        d=google.com; s=arc-20260327;
        b=X51jTgMxKTZiazpxH88ERqEigBxULzQfCAT9okVjj5NbHgqIZpf8+2sMDSmeWum9r7
         +wUK4LzCqAnjOI1jYTUkCH0RpV3s9vieABz8rTABZn32jYSpsv7XMesu1R2EYxHHiZuO
         xdpvFj0nmKOJcwiKDbMaBDavEBzDs4tm8fIkNnagzck1Q2b9KV1KzENiwO0dRlMKIv8j
         cLu+NCiephPWQF4ESaTlC/AzJjb0IyDOt+qA66NHFo5GE9LpqGtWfzyz7iUD0JA5QUSR
         cB/g1FSzvahMWFPY9ONJHRXm7A9g/PvfOgm/9dQdV+8JIAnr79K4keNuT+oN4TE+rGlq
         BIkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        fh=vrzA0nYw/gwmkxeZ8zYCmPN8nUez/VNpgL+ZoqzddEE=;
        b=LIVNheCJeiuBUZVTNO40UjqTCid6TH8UXLYdLz7h5/xHeju7PTmLmysQ6W/W8NmWhG
         L9EdIOqw0+le/GR6txOQzELTLEVbCXEErCc//Oz3NxfdzoHghSVfmH4iH6/tkUufWtuS
         xV5tzGsNRsGDskFYKe/Nf6WwrFbFQV8lKtvSeSFKr8orhY14ObeQEoRYUjvIGXbiFVlc
         nOTA7iH+efxc/9TGzDV9FYGhZ1h8kP9nMr+K0HqUdwuD8HmYUt60UJW7uN2swh/8mIge
         vq+AfeoAq6cUPswCtqdSZNSsSXc5e1/6/M48aXeRE3eb6u8yw4qXgEXbpOXybYQib5hP
         3oBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013664; x=1797618464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=scS1LXpIVvkRf2J1OrLz7Ita5zuLHSi5c/iiFdfyUNCfCykD0xd1i3f4H/dWdYihS4
         mgSr1BfsBnYpKyJkW8nBhXWMMdh9nl0AL0ey7/OURBUDFto/cO2rGXksr7dnDS6hhIpn
         b9eq8Mp9nnqlYRoRA3eH/5hNDKeNEg7YC7zMTud2JhteGHGnF9ZMThbbQ/NvJLG9ltId
         g0wN2DEf2Yl9iLsnQDrKdMNoxyopi5un2Q47zRozbGVDwM/OMUNmOGovW1ae7Iup41BJ
         smIYX4Hcx1qJ3k6GXaaM7XJJo/TJ3JIP8Iicm27CT20mWoOpQSRgy5Pbp+RyjC8q3D6c
         WfwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013664; x=1797618464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=QMTjtVM0EFhUlWZaPOS+t6TfzLD/ZhOwaDh5OYvnfHhoOECNJ4ge39aXZDkWYvep9b
         sX+Fym75ginkeYUQKV/X4PgWiGGAYSbn3wledtfXWarKaZF84RU67Vt6neXKXvoUaDQi
         iaD9cPiiEmBDuqvH2oipA2agxzPGHnCIN5CFZw0YiOqd9KqS4YZ5vEuZyxyNgM/iPLw7
         aGlJJV5bVe1pLGx+YI0bA7vvwLtXMjJejwTGBDB/Rn0nWK96+PP3XpWIpTGZ5al3yfW9
         lZhveayS/xxuaJzA9vSB17Lpy3GtJ+be1pnLDzxNaxzykhizpy+QGndV69Bz2embBKbe
         TICA==
X-Forwarded-Encrypted: i=1; AL+hErGa/60x8Cr4bB6W7buvfhhOqhHKyQMM4drWS6RdjmOQ0tANJEqloytUGay40aeb2ng7oWZGDVge5rGTNaF9Spo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+0JdUXjTURitay8MajAoeT//pkw7c+rV1STazkntE6iw9qWO6
	ZEnAcjq20kbJW8z1nCkN135Jk3jZlKvxrrH8csfNc6yz+7BqiukTgeT5njiN4Gz/aj/G3Gfs3mI
	6GTFHTlXxL1Y3UmWkWPXTN0ztTudB6W0=
X-Gm-Gg: AZFdTZenE6mF2we3u+g+reIJVtA/ML6igu3LrNz0z6cvEvlzNLzFNvE2S713yN+z7Vc
	jJ83a0qwFkQO00dbYU0WOPMIXLY4q7jLgUik4VVOLs5TQzuQLHNogTTaRRF2Mz0FgBMPM1+/kPT
	OJJ3qI5zqz9JaehwQErXEWJc/ujLIhEN2P6BuPUaRfd+npQXm31eL+dBR+XBFcGUwEgbhC6hRgC
	/h/G34HtPgj1ZtQWLz73Qrhbg0izwxi0qvdIznR8ywlA5NTNNiBDeD3s3jVLOF1AWclnUuqJyc9
	Vb8bwk5XXhu0Ai6XBwb/yLIzAkvvvtSzBst1X59ckA66iMDLuG83S4ueZ9BIU+lbaIBFO51nZKJ
	fguhx49VXVG73kd46bwe5BjSnL7gRd1q+Afm9fvCt2dQI8HCf2lqilSLw0QpJ3CsIPdX+gS/+aZ
	BkkgjOfIUi12YHBjdcTr/pOb9ExvQ4kGjv5bYxPP1P0Otj1UPEyaRhY5gQG7Bn
X-Received: by 2002:a05:600c:8010:b0:4bc:2553:87af with SMTP id
 5b1f17b1804b1-4bc27a4d92amr68946435e9.33.1797013663689; Fri, 11 Dec 2026
 10:27:43 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com> <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
In-Reply-To: <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:27:32 -0800
X-Gm-Features: Aa3M54p__EgNFNCAsHF2U11xt8-pkK9VikJwdJMFLnCFsEB1SIxgQHjE-QY2Z0I
Message-ID: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Christian Brauner <brauner@kernel.org>
Cc: Samuel Wu <wusamuel@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Wed, Dec 09, 2026 at 05:56:35PM -0800, Samuel Wu wrote:
> > Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
> > patch 2, would you be okay with the remaining non-bpf patches (patches
> > 4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
> > your ack?
>
> That won't work. vfs-7.5.procfs gives /proc/kallsyms its own
> file_operations for exactly these ioctls and drops ->proc_ioctl() and
> ->proc_compat_ioctl() completely:
>
>   7627a0f7e81b ("kallsyms: give /proc/kallsyms its own file_operations")
>   340f92d82f0f ("proc: drop ->proc_ioctl() and ->proc_compat_ioctl()")
>
> So 4 and 5 don't build on top of it. Both commits are in the middle of
> the procfs conversion so there's no small stable branch I could hand
> out either.
>
> Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> I'll take them through the vfs tree. The rest can go via bpf-next once
> the kernel side is in mainline.

yeah, works for me, thanks!

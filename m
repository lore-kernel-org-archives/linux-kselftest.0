Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578896;
	b=mvogSu+w4hQiYXfsemkv1uvkX0JDvFicKNWoQS8euqAqGB8mS8tfULoMnGcGNQ+gOFKC
	 FQf+uXNJd/rDyNXG1cJCOR34ov7dAmdveT46K/GNUaB0nm5u84oSJwpu14FsGfEE/maFe
	 bmC1KyxUmeZx+x7EUVCpeyvnz4Moj23dj3TWXe6UzMRKt9+LXMjmoOxAij4FtxRIBmlGT
	 WamoARQDJZe2Ff7MlaUYfO2Wo23NASc7ea5wqoPGxJgbuyX3uhwPkSGF3dfBFD5lanqIJ
	 Ocn21vtfvWvqRfayee+4qcFAfIYIkD744zdVZKdSFkaJ/MLaQ6LoEwiwrpSJoXVIbug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gjC2/0biWbBArj6TYMau5so0wTqhnRQFCZK+RoGfCR4=;
	b=srrz9XWxAStKNMECNB9Ht1giUTSoFnVUHZbRZTlmzpZ3xLUHvfJQ3MOzm+06mqjdITDo
	 FR/trohppQuBaaaIJX/EBsFWG4t+hvI0qj5rLLie5GpAjKvgTeUlB2jSPqAYUJS8gTWRd
	 h0AcpRZGQ7ZRGZ1/qWhuS5fkXW4ocOjEJY/eeEdKogktDx7LD0QHH5hWX3KUATAV3b5np
	 cL5n2dBzu896AVd051f2oGfiFa9eE99t+/JBcyFDCItVnH/37B3KaiRYaNV7dvhDWBDgr
	 tuTmdsoN2GbvuNVAhxwo6urSJiqrAh9tihdLHtzI5a9mpsxXW5L2DAHa7yiIQ4oXPLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SAQ0P/SC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA01606A321
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 17:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA01606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SAQ0P/SC
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso16854345ad.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 09:41:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796578895; cv=none;
        d=google.com; s=arc-20260327;
        b=dJN8UeAHMBtRUeXVW7d9e/ElmJeoeZ8n24Ew41KutG3/3llAwgt607K04tXRODiLuM
         lZCK0v8tKGuU9NpgajO0cEYA7z0myGn2GgnLtpw2MpTJS9AHuaTsgwctTrxpxn3Mjk57
         eIGC771IF7cDVujv6R+nhYGCALDSFudOkjKa6u/CnT2eOzgar+fpwFnX76ZxBnJRTMCx
         3NDN0ASj7IwpRpppLykE9W1TSFLkm+LT2fdhNkcqD0LhjEWLrSQFXlpuJDn9Y8GEd7WY
         8X55XyCADPuVQzhDTAej1WM0GtIh7WEr3lSFBCB+tXgG9T39glpaqPxVAZPlQSBFH6jy
         FYVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gjC2/0biWbBArj6TYMau5so0wTqhnRQFCZK+RoGfCR4=;
        fh=e5Ss+YMTXuAflS4nnEC9ARxgGBynOHbYULZJGHqZEvg=;
        b=otlDEZSm9Pm30srHvPwuaAT7eHa8SnQis7rIVJgmSbXQpTlhv7uE7a+6JDlkcYXIde
         LnTcjazhLvxTJY6jrKKvsSYXnM3/QMwNm6dU36a05JXGCUi5RMANqQLVXNxNsZoyuAd3
         Vg/3M81EWFPBZt99kqfZp4WyNfkMRzW2fieEMzWSOJ9eUdRZpQLV4rvY2XI/FJikZVF/
         UGfzi8BzOtiTU43jqytZrSujKO8e2OxF65tsMgVEZT2CzHTuoef2h1JgExmHs67YAH+z
         EO5u4aLGtcwNWNptGmQIZZkXLAbL1yMh6y57XkyBpQM9CNgXl5hWguz8xRaN3r+5Enn9
         P7xA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796578895; x=1797183695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gjC2/0biWbBArj6TYMau5so0wTqhnRQFCZK+RoGfCR4=;
        b=SAQ0P/SC7qVSt9YH3hFZ4COZrjeLDWwQJrc2SqmIyOX5SJEJcdY8mqJELMnQOMAQWB
         5qMtcHCDszOSmgNHFqvjvKtv3f+B/Thi9hLud0RaMU0KGsy9b2zTcmU47AcaX33ikFua
         iRWaHT/MpgYN2UCwSBzklmD7LV7swnBglToXl0tYDwzYX2nNuBEzcbI7IOgPr8DUmPB1
         ns6LzloQgnaLYRSyFh/asORZcDLWNsVkB/hEplBNBh4PJhl2ndZwDk5A5CPXdHqBzQVB
         szC84dVDRy0fFp/Y367cqiN0SOjRCpm9VTM0zCNLo4E6ygh01Z4aiJM0AvieFwNn3PkG
         +7cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796578895; x=1797183695;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjC2/0biWbBArj6TYMau5so0wTqhnRQFCZK+RoGfCR4=;
        b=vXyDXjIn+XOAoyvaPQ4xzD0AmUn3hI0iB3lslnZ1IiSwFijD5+UVdyUPHd6ehm79I8
         fHkGO3F8glgCvtCqGAcgITv+eeKvF6V1w1Aqs01s/DqrkCT31/LIVUDYOMZyB3kWT6Dl
         b+7lM74BwAcTfocyeyzYQKga6Gjs9kW/E1DfbSW27XyOyIn/utDgJiR4JN6OjxHgKSbB
         Vu70tg/kAaBVZmHUD/caB5Z+RXGOJ8zG8muhFTeHXyTKGgGfObC94s2Qq8azWaBXx+lk
         7S2rtsDFIV9GlQpeUHOMHi+Cq07hFpVgojZiRaHDVCkz7KTuTlgxzKXUe30+4gqEt/dO
         LIEA==
X-Forwarded-Encrypted: i=1; AL+hErFvK5Nw60PUa5t6CayjhwieR/iXxeTFfWkbBIfkC7nYLfCCs8eU3V4W2Ra1546SejT+4EouWkn9Y5Pq4yw9j3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+A/Hxy583iJ9grXTvpvbv3k5Z+P406FdA/zta6+XP2EHjUru0I
	L9v2nwxbWurvMVSmgeHyq9JDbZDUHeGIfnG/1v/bOw2alUjFAYzqXtkkkpndsgcbbHFuj36SqoZ
	qFw7MBqDRLsr/GPh/h2zSo69IuDwxvWY=
X-Gm-Gg: AZFdTZdJh31kunFOWn9bCX+2jPqtIn3eEaUgC0zt+/kDm+cw8GP1S2lGCxpCu99kbHJ
	eZq0Zm/ELmf6G54If0E2ok5Frd6t6XGpBaUJzGh88+fkaLllvEAyLFfiw8r7MGiDhvsdHzzHMOF
	PHX35D1Ii7yMH5sfy+GJgw44owbVvv15aM9x0lXF8ZNZHaPdWzLapQLZ4J0b34dT5y+rrZvQxkF
	cEU2XWXkTL1K8GfFktIqB9xdb0evOwymazqLjDSFWrSeqv0losRnoEaMe2huSUa3gX/DRX6Cl+z
	yMyM7IEM6NOj86fj8PZFdCHcUHabHjeWkbT4lAfjOf4BFh9BmC317BCVId8XUbIBI7IlYe1h+Zf
	I+tD/J1SDgqC7aFy/F4JLwdxHGwj1L3TRG4BPRB5Y41R9O1KgqAd9X/+dEZ81lpAsxdK1K6DTVf
	GmMADXbD7s1FrGR+7QmIAt
X-Received: by 2002:a17:903:b87:b0:2ef:e8c6:ebaa with SMTP id
 d9443c01a7336-2f1ba24e8a3mr59994275ad.12.1796578894778; Sun, 06 Dec 2026
 09:41:34 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125004911.3937193-1-tweek@google.com> <179652060664.2428268.17171719411523418801.git-patchwork-notify@kernel.org>
In-Reply-To: <179652060664.2428268.17171719411523418801.git-patchwork-notify@kernel.org>
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Date: Sun, 6 Dec 2026 09:41:22 -0800
X-Gm-Features: Aa3M54rM6uQjH-MKoXwSP36dfPQgUgwJkdlCVxsfF28qLooe6Zu_EAoJWBU6Mhs
Message-ID: <CAADnVQLXP1zXHRtTvHz6uGg52VUftGT5y01f8yrACx5ydL6rLw@mail.gmail.com>
Subject: Re: [PATCH bpf 0/3] bpftool: Reject non-autoload programs for light skeletons
To: patchwork-bot+netdevbpf@kernel.org
Cc: Quentin Monnet <qmo@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Shuah Khan <shuah@kernel.org>, Leon Hwang <leon.hwang@linux.dev>, 
	bpf <bpf@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Siddharth Nayyar <sidnayyar@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 5:30=E2=80=AFPM <patchwork-bot+netdevbpf@kernel.org>=
 wrote:
>
> Hello:
>
> This series was applied to bpf/bpf-next.git (master)
> by Alexei Starovoitov <ast@kernel.org>:
>
> On Wed, 25 Nov 2026 11:49:08 +1100 you wrote:
> > When generating a light skeleton (bpftool gen skeleton -L),
> > bpf_object__load() skips non-autoload programs (e.g. SEC("?...")), but
> > bpftool still emits struct bpf_prog_desc and link fields for all
> > programs. This causes the loader program to store subsequent program FD=
s
> > into preceding struct fields and leave trailing prog_fd fields
> > unpopulated (0).
> >
> > [...]
>
> Here is the summary with links:
>   - [bpf,1/3] selftests/bpf: Move verifier failure tests out of test_glob=
al_percpu_data
>     https://git.kernel.org/bpf/bpf-next/c/ffdbdc1d9f34
>   - [bpf,2/3] bpftool: Reject non-autoload programs for light skeletons
>     https://git.kernel.org/bpf/bpf-next/c/1b1048d8af5e
>   - [bpf,3/3] selftests/bpf: Test non-autoload rejection in light skeleto=
ns
>     https://git.kernel.org/bpf/bpf-next/c/79c87fa4527b

I reverted this set.
The patches are not correct anymore and conflict with struct-ops lskel.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096681;
	b=kgEWDhDaqNRA0UbSlhEh4sGdaBFJOdQl6bVtv2sKlyKnM1uIu5ElaFQUdNxZnjVTrapw
	 UetST9JaO0P3Sc3HlaxvqrxJJMip+uaw6TsdgrzlSHLF/pbaaWbzyK2jN0+VCAIUISy7O
	 xTs5tOqWVmn/1NnNQiL2ltZvFVU3MvSRLGDsH06S1ODRkEFdLzOqZ9plBMc4QPKsZ/EEW
	 mLwodUEz/VAmxvYsAQW9dZdaMW7Zo9mfvlFt+g1lFpdjMrU95e1N6c+cVsYUQnVMHUP4K
	 G2z/GM0oKSa+WW87jFv0gMfiOTEwKGWZp2kPCwiGmrL+e8tgq5+v238LtU84K5FHBCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=5t93I2uN3C0PF2zyi4Nb6pF4F+i5c7KvwaEMYVSm6aQ=;
	b=4uEgKU+wYotC0zsihEpVXN3RkZTJjsE5ycTetG8u84Z5IzpF/1wTUxC+QnqCKD2YxlFt
	 7KjM23seNL35kR8MinM6Bj2L5/1+xPRhStkJUVr39fZz0BHIoueOZSiOrA/LEZ2rWe7he
	 Gygb3McL7tOXqzv6Hbqa7OXbYuPe7wcIcxHOdNBK7bsCU9gl2fq1cS4u/CYI540mHCPZP
	 56+2JQLeGd+ozIlkT41SAT0wwlD27zRTKWWIkODBOZXQq2pR22FV/7dFiNU1nGtQtCRfs
	 ihirFt/Di4GCLSDxFIpiNVOJ8dioGHQTyn0AnxJ2e+ptO0enGyN3kbaeHDbnYn23ztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9+XyOOV;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C44606A32C
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 17:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C44606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9+XyOOV
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f037541aefso710187e0c.1
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 09:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797096679; x=1797701479; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5t93I2uN3C0PF2zyi4Nb6pF4F+i5c7KvwaEMYVSm6aQ=;
        b=i9+XyOOVDqg3mnsFCfk91MIRSWk8wIOry8KKkgWNwYq6onmOtv33L+ABN7oydCr0cD
         6tFZEO6jkjwHg4kd/1JeoqnodmLPgfzzQ623gDKoV0qxbIAQyysPZFEncwpI9ykXao6w
         5wDYi9yH8aiWtZV1JAsT/FYRTQuKKKtzJEBsurx4/WNYJY86DB7FmU4dV32rPke8mRJI
         5+vbIRfE30Fd3V6cYXz8CpFq2EXkIc2hhdyi/l7/Sh+O1HSWDRSfPQ2IyJwDO2KW45PH
         bvTsbkQWIgCDQrWnTb0uouiLzoeJDswCpGanIvhq8YM9nm13L8tmO6buPPIoDy7+TRTs
         kljQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797096679; x=1797701479;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5t93I2uN3C0PF2zyi4Nb6pF4F+i5c7KvwaEMYVSm6aQ=;
        b=R6URAvJSQ7nuyiYpmkpUTPy9IeQyQnpk3fnpnRrl7rfeLbD4xbNMD3FATBb1XLOGFd
         o4QxsYWWI3kSSUYG8Z6STTD4MxD3wcwJMLailKG5Bjgb0XMPV91cg63EbUQi+TXK/hzM
         VvJnPKB5PZzTx/FNz0QI8GXeNhudjNnAokwpkzFvsGII9Cl85m+IQpS8sTWghm9rXA8B
         bG9IVuvrUkJhnJDOl1SaHpRPsFH4nRX6rL5rdV5tVvfMMiA/mhcjuLsz6hY6oIGRLcBX
         UOzcOEswKVtwo6goDuERI3G+MWcD/yDeXdW8PHseZqwy5pceCt74bABT3+Sn9WYx0MCU
         QvCA==
X-Forwarded-Encrypted: i=1; AL+hErGA+l7Joq4YDDXcJtJFIZCY+kkx4NKgggW7NCcc3fQ+lKR0bi84act+iW4gqp/saIEtqHXITCgvYt2JIZ8kNtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcknfZGyd4GIygyDKEaaqMeKcZxD7sYwsHBPDMhulQT++6DyRm
	em+i7BGMPWiM3WJcFbFl6dgGB5g29oKWZabj0hccAee0WeiCI153K1vp
X-Gm-Gg: AZFdTZcl7jmi4BCg3wKlXzksYeEwf69BScPdXbTfNof1qtcWXWh5ZKZw2DJsAGdEzQG
	unsi0evOoHfQvp09UKd1nwmQS8lz9fu/GFohSox9tX7sdx615T6SegZnzII2bUFZmVGt2xw3dBE
	jlHhKc4Ef66CbN2QHw1A90Cv32ozfEzz8yW5YQtmeGbGFFx+bGcUDTNBJgvC+nAJoCb05m5ukB5
	WK6JWWC0JZlF4li665KXbUfvUWpjyBPjf8xvMWn8oVXhazyitx8VUcLOQcxiFiHkIzakKnJNQ5t
	g72pejOiw1ei5Qr9j/ajILObEoZ1gTMEimwxdWENBqOT/+goyPkstD+T6Hxif6ZxtHD7bQNcCg5
	alYlsO0EAV4RnC6CzZdaAzRMhijW+m3++MUz+fTnviCVFaPDvcyt8efNmNpfsrv8NxIAR0iRSHd
	niW/Ve6dfs3BK5fsr6aYMzFp/BlpIp1BGyR0o/pMjh5BZ/aB7FrHEi2ZYix47x6cbyQrYdCcUOV
	HcXAtT/kwswyWD5xLmv0383G1lQTSkZrkQtNls1Q1NBz2C5oRPAlazTtBS+JUhdfO+0JXA+Cu1F
	o4EWZK+587SS4ATH/DBGfnO7u+DL/OcVtPP58QxfY9NmKHYmPH7+4dQw4o2bAJdEYGA9Vph4fR/
	VV5iR9Ef4yuPEuh98lYKuOwFMiY0o0CmxyS4zEOLSRPL+QsCnxMEZtPY=
X-Received: by 2002:a05:6122:4b1a:b0:5f0:5058:ec76 with SMTP id 71dfb90a1353d-5f17ea9c7ccmr1723625e0c.13.1797096679239;
        Sat, 12 Dec 2026 09:31:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479b3f25sm409435241.6.2026.12.12.09.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:31:18 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 09:31:08 -0800
Message-Id: <DNIXLO8CIVT4.L5B850PGN8PR@gmail.com>
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Alexei Starovoitov"
 <ast@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Omar Sandoval" <osandov@osandov.com>, "Petr
 Pavlu" <petr.pavlu@suse.com>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>
Subject: Re: [PATCH] bpf: rename BTF ".inline" to ".extra"
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Alan Maguire" <almagui@kernel.org>, "Stephen Brennan"
 <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261211184657.924216-1-stephen.s.brennan@oracle.com>
 <DNIAZTT95UD4.1J6ULN184XUFE@gmail.com>
 <982a1666-e295-44a0-8bf2-8ba1528e10d5@kernel.org>
In-Reply-To: <982a1666-e295-44a0-8bf2-8ba1528e10d5@kernel.org>

On Sat Dec 12, 2026 at 3:32 AM PST, Alan Maguire wrote:
> On 12/11/26 11:48 PM, Alexei Starovoitov wrote:
>> On Fri Dec 11, 2026 at 10:46 AM PST, Stephen Brennan wrote:
>>> The ".inline" BTF may soon contain more data than just inline function
>>> call sites. To reflect this, adjust the component naming to use "extra"
>>> rather than "inline". This means:
>>>
>>>  * The ELF section becomes .BTF.extra
>>>  * The kernel module name becomes btf_vmlinux_extra
>>>  * The sysfs file suffix becomes .extra
>>>  * The Kconfig becomes CONFIG_DEBUG_INFO_BTF_EXTRA
>>>
>
> Thanks for doing this Stephen!
>
>>> In addition to these global renames, adjust local variable names and
>>> comments to refer to "extra" BTF rather than "inline" where appropriate=
.
>>> There are no intended changes to the BTF itself. This is just a rename.
>>>
>>> Note that the config name is changed without a transitional step to
>>> migrate old configurations. Users who built a config on the old
>>> BTF_INLINE name will need to update it.
>>>
>>> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
>>> ---
>>>
>>> Hi Alexei, Andri, Alan,
>>>
>>> Although the discussion on the BTF global variable approach [1] is
>>> ongoing, it seems like there is concensus that .BTF.inline should have =
a
>>> more broad name like ".BTF.extras", and that this should happen soon --
>>> before tools begin consuming it. This patch does that rename.
>>>
>>> It is based on Linus's master (applies on bpf tree master as well), as
>>> my understanding is that we'd want the rename to occur before v7.4 is
>>> released. It does unfortunately conflict with commit 6a82d647cfdd9
>>> ("resolve_btfids: Exclude the code of kernel/bpf and of the JIT")
>>> currently in bpf-next. Thankfully the conflict is minor, just context
>>> lines changing.
>>>
>>> I've compile tested y/m/n on Fedora-based configs, booted all of them,
>>> and am working on running BPF selftests now.
>>>
>>> [1]: https://lore.kernel.org/bpf/20261208010400.2462647-1-stephen.s.bre=
nnan@oracle.com/
>>>
>>> Stephen
>>>
>>>  .gitignore                                    |   2 +-
>>>  Makefile                                      |   2 +-
>>>  include/asm-generic/vmlinux.lds.h             |  26 +--
>>>  include/linux/btf.h                           |   2 +-
>>>  include/linux/module.h                        |   6 +-
>>>  kernel/bpf/Makefile                           |   2 +-
>>>  kernel/bpf/btf.c                              | 174 +++++++++---------
>>>  kernel/bpf/btf_vmlinux_extra.c                |  29 +++
>>>  kernel/bpf/btf_vmlinux_inline.c               |  29 ---
>>>  kernel/module/main.c                          |  10 +-
>>>  lib/Kconfig.debug                             |  14 +-
>>>  scripts/Makefile.btf                          |  10 +-
>>>  scripts/gen-btf.sh                            |  36 ++--
>>>  scripts/link-vmlinux.sh                       |   4 +-
>>>  scripts/package/kernel.spec                   |   4 +-
>>>  tools/bpf/resolve_btfids/btf_colors.c         |  22 +--
>>>  tools/bpf/resolve_btfids/btf_colors.h         |   2 +-
>>>  tools/bpf/resolve_btfids/main.c               |  38 ++--
>>>  tools/testing/selftests/bpf/config            |   2 +-
>>>  .../selftests/bpf/prog_tests/btf_inline.c     |   2 +-
>>>  .../selftests/bpf/prog_tests/btf_sysfs.c      |   2 +-
>>>  21 files changed, 209 insertions(+), 209 deletions(-)
>>=20
>> This is huge. All that is not necessary to do in bpf tree.
>>=20
>>> diff --git a/.gitignore b/.gitignore
>>> index f3efefe2db77a..0f76aae80596e 100644
>>> --- a/.gitignore
>>> +++ b/.gitignore
>>> @@ -73,7 +73,7 @@ modules.order
>>>  /vmlinux.symvers
>>>  /vmlinux.thinlto-index
>>>  /vmlinux.unstripped
>>> -/vmlinux.BTF.inline
>>> +/vmlinux.BTF.extra
>>>  /vmlinux-gdb.py
>>>  /vmlinuz
>>>  /System.map
>>> diff --git a/Makefile b/Makefile
>>> index f60562fdd64b3..50653a3655bd9 100644
>>> --- a/Makefile
>>> +++ b/Makefile
>>> @@ -1781,7 +1781,7 @@ endif # CONFIG_MODULES
>>>  CLEAN_FILES +=3D vmlinux.symvers modules-only.symvers \
>>>  	       modules.builtin modules.builtin.modinfo modules.nsdeps \
>>>  	       modules.builtin.ranges vmlinux.o.map vmlinux.unstripped \
>>> -	       vmlinux.BTF.inline \
>>> +	       vmlinux.BTF.extra \
>>=20
>> this can stay.
>>=20
>>> -#ifdef CONFIG_DEBUG_INFO_BTF_INLINE
>>> -#define BTF_INLINE							\
>>> +#ifdef CONFIG_DEBUG_INFO_BTF_EXTRA
>>=20
>> rename can be done in bpf-next.
>>=20
>>> -	vmlinux_inline_attr =3D sysfs_btf_add("vmlinux.inline", NULL,
>>> -					    vmlinux_inline_link->btf_size, true,
>>> -					    vmlinux_inline_link->module_name);
>>> -	if (IS_ERR(vmlinux_inline_attr)) {
>>> -		pr_warn("failed to register vmlinux inline BTF in sysfs: %ld\n",
>>> -			PTR_ERR(vmlinux_inline_attr));
>>> -		vmlinux_inline_attr =3D NULL;
>>> +	vmlinux_extra_attr =3D sysfs_btf_add("vmlinux.extra", NULL,
>>=20
>> only this one is needed.
>>=20
>>> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_inline.c b/tool=
s/testing/selftests/bpf/prog_tests/btf_inline.c
>>> index e630e5f0f5fa5..aa274fe3a7dcb 100644
>>> --- a/tools/testing/selftests/bpf/prog_tests/btf_inline.c
>>> +++ b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
>>> @@ -6,7 +6,7 @@
>>>  #include <bpf/libbpf.h>
>>> =20
>>>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
>>> -#define BTF_INLINE_SUFFIX	".inline"
>>> +#define BTF_INLINE_SUFFIX	".extra"
>>> =20
>>>  /*
>>>   * For a specific inline site, verify we have the right function,
>>> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c b/tools=
/testing/selftests/bpf/prog_tests/btf_sysfs.c
>>> index 3fde8598189f4..76834fa31e188 100644
>>> --- a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
>>> +++ b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
>>> @@ -11,7 +11,7 @@
>>>  #include <unistd.h>
>>> =20
>>>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
>>> -#define BTF_INLINE_SUFFIX	".inline"
>>> +#define BTF_INLINE_SUFFIX	".extra"
>>=20
>> and selftest changes.
>>=20
>> pw-bot: cr
>
> I think we should rename the ELF sections to .BTF.extra too as in Stephen=
's
> patch; it is likely tools will want to read a .BTF.extra section in modul=
es/vmlinux
> files at some point so keeping name consistent there too has value IMO. S=
o concretely
> that would require the vmlinux.lds.h change, the kernel/module/main.c cha=
nge, the
> kernel.spec change preserving the section and the few related changes in =
gen-btf.sh.

rc7 is tomorrow. 200 line diff is not something I can PR at this point.

user space would have to deal with it then.


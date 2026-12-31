Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.84.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737538;
	b=ugYvoz7I6boy2IZDN/QV6aRbLLJSR4JcsLcpc2h1sS5QGPaozYWbgGuRy7NK/AcJ7AQ9
	 WGIyprgl4S35IQT6wtuPTuuXa8B2OuwYlzNzZLY1EwLlZt1MpX+4AGsRiXszwjSYd/MOF
	 oqOGCGKtJPg7Y/yeUqrUcPzxxuxkZMeDktsaB3QFFSaEKFeNFNfk6mcnkziRlu56eztc1
	 nq+5JbZCgHt1IAgVqsBscqPZ1ivc3RZ5Y/Xjms845icgTFCiEb6md+4GDFpchONLQWaCB
	 reCVf54jt3zxRXk046034OyEGj24ly726JZPPTXWPizady2AHoQP0W11msj7DZJYK0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737538;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Info-Out:X-JNJ;
	bh=CGFpxvkTzPjWr/mM2z9BYwA14KTcZz6hL2POajem/2w=;
	b=33BevmNT238YyAMS0tGKJqbz3waxblPhMoW6rzOdZ3M3M1a5jH7ZanPMnMEXirzGg+aP
	 0LWN9+rrDDtsZznrFs95VEq6zjuoZz7j43oBPNvTFnGOqdnywbaznvEO780FoIE4E/RZw
	 GZUilPd+e8a8AdPmGB0awSpC/y6tRWNphLNOgCqD+Y6es+BGdDW9R1d3epXqL4lE2dsP7
	 iTlWRVIvMukjoFtFYYE7KQkHPGeptmZDTZqzBbwAZM8dDQraosuuLiXjD1LJx2T6DE7k0
	 DZxDNSxU3Mlq4w7cj1EosBgNBqxtU2D8TqdaXg65P5qg52GXrDHeqX+Cb9sY3DMhiHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=g2sXfrcq;
	arc=none smtp.remote-ip=57.103.84.182
Received: from outbound.qs.icloud.com (qs-2007f-snip4-1.eps.apple.com [57.103.84.182])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F4E606A684
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 17:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F4E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=g2sXfrcq
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-9 (Postfix) with ESMTPS id 0BD353002C97;
	Thu, 31 Dec 2026 17:18:53 +0000 (UTC)
X-ICL-RepId: 01a2cd1c-9c0c-71af-8627-d31db110889f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798737536; x=1830273536; bh=CGFpxvkTzPjWr/mM2z9BYwA14KTcZz6hL2POajem/2w=; h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme; b=g2sXfrcqMGlH01AHmYlN/0CYV/MnPKo763GfB7CFX+T9rVEBMlos/Atc7T+O2Bq0/wg0u3Z4cXGzS3+5bnpQ4RZasauCYZtjk8B7Gj0jSYmj9oz17/1G06vqdYzrPEb7jH5wQCpQjz+6a1/gMLR4Nwq0lFIJZAHnI/2+js/3EMG9w8EY7BVPEn9MI5A8JHjHuQSfPyGDxWJ6Wkd+7yFiw852yfz3d0ufT09H6zF+TzJnaDy5dLDIH4ltIsz/NjSLp2zOfinsju1jW5s4BrtnDTI2QnOXj/9FmhsKAgFxP2U1+Lr73iZbOAW1q4+VMb3w+x22H4e25Qv7zXV3ywSSNA==
Received: from smtpclient.apple (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-9 (Postfix) with ESMTPSA id DBF2B3003CD3;
	Thu, 31 Dec 2026 17:18:52 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH RFC 1/3] entry/sud: add PR_SYS_DISPATCH_TRAMPOLINE_ON core
 plumbing
From: alexanderjarnold@icloud.com
In-Reply-To: <87tsjt4c4c.fsf@cartola>
Date: Thu, 31 Dec 2026 12:18:41 -0500
Cc: Alexander Arnold via B4 Relay <devnull+alexanderjarnold.icloud.com@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>,
 Andy Lutomirski <luto@kernel.org>,
 Borislav Petkov <bp@alien8.de>,
 Peter Zijlstra <peterz@infradead.org>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>,
 Kees Cook <kees@kernel.org>,
 Oleg Nesterov <oleg@redhat.com>,
 Elizabeth Figura <zfigura@codeweavers.com>,
 Paul Gofman <pgofman@codeweavers.com>,
 x86@kernel.org,
 linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2D40C169-6CCE-4574-B88B-29A2EB7AC49C@icloud.com>
References: <20261231-sud-trampoline-v1-0-450f07bf57c2@icloud.com>
 <20261231-sud-trampoline-v1-1-450f07bf57c2@icloud.com>
 <87tsjt4c4c.fsf@cartola>
To: Gabriel Krisman Bertazi <krisman@suse.de>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-ORIG-GUID: xqjJYtmAzLUCb9uXHwuxEFsa5-FsMFZc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2OCBTYWx0ZWRfX+lptxlv5qz7f
 oOaW6sCG12sRgeAkw5Eh8gHc6amh0V7UBVic6/jFPwth4vuxfoULf0Oguqbn5I7s2SbmHNUHmSG
 1xgh+Q3pga5E+YoSw3hKtAdnwepS6Vsjubb44R/rPRA/4NJ6Gqof3Bm6rnzFagX6Tq7WBz+EHq/
 MX5O/6gIJaqZzZH7BfIgPG2rfgA5GLQMqhpZay60Xd5wnTDdHXnDN8DutVstbkYkqx8ru6/Ejb+
 yexFO+Kx7Ht6HnVIi/s7cUVG4tyh75tCtaKi9eWz4A6zsASqLSjcw95O0AZdcA/Aud6YGSbTJlU
 MKBOBE0B3ml1rs7Uo6cmN3Q/05e8+kOovGExSXq9YO5YodAhzd7sTZczJJbUUM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2OCBTYWx0ZWRfX/XP6SJ5qN2tf
 0TsMD8r0BzuAxF1CbF3CMxkQM237kt+KQX9eNLuAgmnagqOj+/bVdwjDI4l3Gy/Wb7XRpmZoRZ/
 5ufvG83LL96ZgKnEfxmXVtcFQ7tpU+M=
X-Proofpoint-GUID: xqjJYtmAzLUCb9uXHwuxEFsa5-FsMFZc
X-Authority-Info-Out: v=2.4 cv=XeYcX455 c=1 sm=1 tr=0 ts=6b368e7f
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=HmMFWD98CSUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Lz8lNifEoAKVmCoaIBl5:22 a=50o8XvzfaAj-AnhJYp_H:22 a=VwQbUJbxAAAA:8
 a=v3ZZPjhaAAAA:8 a=lE5p0aozc_fSu8YoRAoA:9 a=QEXdDO2ut3YA:10
X-JNJ: AAAAAAAB27GZPCIkJqYwbHdq0wcH92P5/9xU7jL7b9HBTGBM676nT5+el2/+HjiAKC/Epj
 8e22w5L/9lDEW4JNGyGlsTtoiz6iXsUPHUNOIbz7fQwhqPS2zlXOinlJ0M+6bz3FCjIJMs
 OcLhKwS9Z38RTP1hO5iwm7RlojQSqTgAN3tUIGbPB0qd0YNpjPP/1CKCVXPoPZcBfLAhP3
 aWugr7eSwu4/gKGZCmGNWBX7+qRGHB30RRpHnuCRnIFweieNofRyWWv9W8fQdCnhKoYiU4
 dU63a9kYsi4Miak9ggaT+mV4WD6WkE8hAIpjZf9qpRsRdqsFJkp8bJU3JLM6s//0Fqayg3
 34S+1+gX0c9fRJqY8jHY9BlCJcCkrCrHLwO540DNw1w8XiK66Th+gDqSVEIIz/dnzGBcGa
 6b/2GC5gg1U6uhUAa1/rD1uAFkWYisOvh8O3C+Z6BJhGhdxbWkKDpq5c4Amo3q8xwud0kq
 tXrn8r7oYXhSSzW0GeOdB7F3cMz0As3iH9uWsloQc76yJTkAKprzcs6CHHZhoMPdXzjakf
 m5ShkA61qXPJ0+pQc2SDpR8P3cJirJT++mOz6j0SrtQs8BoRUbLClfECjwN260oJkwI6XJ
 yoRLwZ/n9LNtY/8viNotmsCxmSjhZXsLoVXR9BHH8EER/WQTutbeiZdFMArjFfSdXzIJa4
 CzNQZKb4yONCB2ERDt1Ggn5Q2QFWZxIOTydJcftJsi1WnpnAlDk+jq/5VQJ3UzIgRLj5K9
 ES+R2UFA7U9t7M8az/tZUF5qIDiQx7CzV3UeiNLRH1iJzwYhfPdCj/+JGMHdFdblinICY2
 vFWKY/Og3xB8X2/AIC24AL72FyXERKvcvxuAr6t6ZGihqGG63YoOvE3CcR8Iqya5q0G4SG
 1U9btNtrxWxDYOpMG7uJDPPYCsIAaDI7EMfJXQ4LayKWGNOjFW3h1TUzBRiI9FTNeG2PFX
 nUBgYkZKhskt0RTbITLqgmI7UsAf8C7X3Iu8qsolyXugUP1QkPeuQWvV1QoyrOci2xgTyk
 fVv7izIIgpUs0PnMHFwSxxJ9mFhH7K4izNKaZynCGK6jxb1xoZH94tt+/0Kq+OOOyfhFd6
 /1kTozeZ7TOOCXXy5LlYorGO/BI5V7YLTM9TsgHfkWH2CqVpYvywqrezK/RtMOmppKI8Vq
 +or6irRe0dKnxtlXul76KPusRQHKdM765Ai04pXatmJdLtBZnbj4URE37m0W0EmeadLlV4
 DaBju79lBUxN/KYwKpd+kXUaaYsYNVep9X5pa5GcE2ToqwCSrAjCtpd66bxl+4oiEdUlXt
 wZO0osJpSzs9h3Z+2B1czL+FRICCijZEQmVYKuid+faoF0JK5auQU4tFJfTy6bqPGPqDie
 RaXlHfpMyj7BgOKPFeLOivf1CjIl2J4t3M/cji2iZ11CxpFDXganQwl84TrDLeOJ5Rd3ce
 2TYPwsBVbBdWDTLK7i/eS1mHbWVMWt22OwC0HvSF8OQhoZYlk6FK3ODXsA7+Aue65gzYPz
 cGA/NcLJvG6PBVs7APqfBPzwXecUpOmgHXETrNr2KX+cMny+sL9RLPjyJJkHmkLlpSv0Xc
 8oYUGLQw==

Hi Gabriel,

Thanks for taking a look!

On on_dispatch: you're right that it looks wrong there. I added it =
because those force_exit_sig() paths happen after syscall_trace_enter() =
was already skipped, and without on_dispatch set, PTRACE_SYSCALL emits =
an unpaired syscall-exit stop on the way out. That's a pre-existing edge =
case unrelated to the trampoline itself, so I'll pull it out of this =
patch in v2 (and can send it separately if it's worth fixing).

On fast SIGSYS vs. a trampoline: FPU/AVX save/clear is the biggest chunk =
of the ~1.5-1.6 us entry cost, but not the only one =E2=80=94 =
force_sig_info()/get_signal() still takes sighand->siglock, =
queues/dequeues a signal, saves/restores sigmask, runs =
rseq_signal_deliver(), and pushes a full rt_sigframe onto the caller's =
stack (which on Windows x64 has no red zone and can be near a guard =
page). Also, skipping FPU save on a SIGSYS handler would silently =
corrupt caller vector state if anything in the handler touches XMM, =
whereas an explicit opt-in trampoline entry point skips all of the =
signal machinery cleanly and lets Wine handle FPU/fallback itself (and =
avoids rt_sigreturn on exit).

On eBPF: that could maybe cover a few pure read-only calls like =
NtQueryPerformanceCounter, but not general Nt* dispatch =E2=80=94 most =
calls need wineserver IPC, blocking, user-mode state, or exact error =
handling (for example, the The Finals regression Paul mentioned was =
spamming invalid direct syscalls). Wine also runs unprivileged, so =
requiring CAP_BPF wouldn't be workable on typical setups. A generic =
trampoline handles both valid and invalid calls with no extra =
privileges.

Thanks, Alexander

> On Dec 31, 2026, at 12:02=E2=80=AFPM, Gabriel Krisman Bertazi =
<krisman@suse.de> wrote:
>=20
> Alexander Arnold via B4 Relay
> <devnull+alexanderjarnold.icloud.com@kernel.org> writes:
>=20
>> From: Alexander Arnold <alexanderjarnold@icloud.com>
>>=20
>> On architectures with costly signal delivery (such as x86-64, where
>> SIGSYS setup_rt_frame() saves extended FPU/AVX/AVX-512 state and =
calls
>> fpu__clear_user_states()), Syscall User Dispatch (SUD) incurs =
~1.5-1.6 us
>> of kernel entry overhead per intercepted syscall even when userspace
>> avoids rt_sigreturn() on exit.
>=20
> Is the overhead solely from setup_rt_frame?  If so, could we have a
> faster signal delivery only for SUD that doesn't save FPU/AVX/AVX-512,
> by assuming the signal handler won't touch it?  I'd much rather we =
make
> signal delivery faster for SUD instead of adding the complexity of a
> separate return path.  I understand there are other problems for games
> with sigreturn but it is not clear to me what they are.
>=20
> Either way, I was asking Wine devs on another thread if Wine could
> implement their critical Windows syscalls semantics using eBPF. If =
that
> is at all possible, having SUD call an eBPF hook instead of jumping =
back
> to userspace would be a cleaner approach.=20
>=20
>> static void trigger_sigsys(struct pt_regs *regs)
>> {
>> struct kernel_siginfo info;
>> @@ -46,6 +62,7 @@ bool syscall_user_dispatch(struct pt_regs *regs)
>>=20
>> if (likely(sd->selector)) {
>> if (unlikely(get_user(state, untagged_addr(sd->selector)))) {
>> + sd->on_dispatch =3D true;
>> force_exit_sig(SIGSEGV);
>> return true;
>> }
>> @@ -54,6 +71,7 @@ bool syscall_user_dispatch(struct pt_regs *regs)
>> return false;
>>=20
>> if (state !=3D SYSCALL_DISPATCH_FILTER_BLOCK) {
>> + sd->on_dispatch =3D true;
>> force_exit_sig(SIGSYS);
>> return true;
>> }
>=20
> =46rom a quick look, this looks fishy.  These checks handle
> unexpected values in the SUD variable and the case where the pointer =
is
> invalid. Both cases are a bug in the application and not a dispatch
> attempt.  Doesn't make any sense to set on_dispatch here.
>=20
>=20
> --=20
> Gabriel Krisman Bertazi


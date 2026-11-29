Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795930087;
	b=w8NEHJVC0nN8bTGkNqF6520kD+bQu2Ws3MAjFITcO9MEp0nu3nsUp7Ts4RR5X3YtrNcv
	 VuyuYbZPf3JMFnL6Ivq+F2VVKzT4cHSBWe922f7uJO+KO/7fLdUma6QxCWTT23mOmEJba
	 DfzapN31nExQnZiqdaSlIXkbmtQbf2YSWFxw3uWqd4cmdv/SaxADFYZRstyMJef0+hxS0
	 mIouanRMVUmT9jqAraLgryCMWLAby4HJMblTwj2GCB4kG4P8CMDqb45VGW7u57iK0/8Cr
	 W53MSyHwstFTZRx91tZDMQEtWFvndTGZv7+CSxksM9+PQ7gXt9J25xayJfhbbU/D4eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
	b=pXAUSDv8es/FqfDjpg2Q0xeVEf14vTGnQnu4lRQxY1ZBg88o4yoLbIzIoZU949HVMNxL
	 285Ju/j1m072vVDG75ImGZ7wlelHHM5EQNwPuZfmWAXZHA1D/aG+MlnszfiMROggxWdOm
	 RaZiR05n070f+g+Bnc4sAgs2E0rX854L3Q00u1RFOzkgHswUxRvYAVkFIKKObfMEYn1kI
	 wvr+iZUwxOig6H5maQUkTKHtkg3diPFU3eWNzH9aj+K8XqRXzDmrjcU29rqBiFy/rBk5b
	 +NVn3Ib+JRiYV+Gk1JM9nEgtXs8vKjEEtp3LMfYuAXSwA7vh1ys0G8/v1W4i8QE8AgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=tPlTZuKU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154A9606A323
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 05:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154A9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=tPlTZuKU
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4263581f8f.1
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 21:28:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795930085; cv=none;
        d=google.com; s=arc-20260327;
        b=BRWhXnJaF8K5qAr+E892GVWC2HZ/6BuX7JYIy4K14el6T5iOFeY52l84BuZZqXkOdc
         /EWJPIBSC2wPHQPWX3ZfLcA91DB/TIcCbJM9dmx/j1TP1uSn/Y5tXxP00YRufbVFv35Y
         X186sUWtFPVDK7YQ6WBM+rHMPZObVWkWUzK9QrNeVVftxye9KFYzRNw7q1UsSRJdd+De
         6eNoPYpIyTuh/ZyKJsrukKkXllxufY7lkusTSvHIuiyvmiDCoc8MIEs+k1xQU9Xni20P
         8EjJMhRzHm27q2pYe3eDpxPNxTEoJG0WklBiqHMghf7fcPRfkmWpSoCbpTVzZWb15cHw
         JRkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        fh=pgS4F0sYdLWNJpucv+ZlBk9eZofY96l6uzBGO3Wij7g=;
        b=rIrDpZcaDm72YYzeQcgN2sjl8s7cGu7dar6TmpYucmEBhFjvn+/9iVnOnjJf4a9URO
         Vpjzx5LDfqtOEMEqETZf7BysnteRJoV83j6k+5CmTOcmZwcnM+3hXxrz7VMTegoKwDES
         m746zH0gpoKBremDm93kuxJgf+oqiit/8Wi91iEKdPXjFxOKtHcEtHg7pL+1vSliOH7y
         M1ma8SmM/kHlGuuhu/fYJFVccz+xAURYCy1DGL0lvxgm6fQGmGAxgJg6eh3bI2QBo8qA
         Ah5jlm7zVBCI2rBDhi6ip+ZF7+dSu/kbP1VY9/XU9R1aluL/JqXbue59mzX0Q4QCp5Cn
         aX2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795930085; x=1796534885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        b=tPlTZuKUS29QaobwKT16PP5N+ilI8gRS6fMNqGkdQgKcg8omCiWm30ZtT2W0z+bIDD
         /Z8FLES9ETJqiqHNrbB1cvUPgu6vpaz5svYFI5wXDnSG0pPpHzCkdiOoLhonsc1Fg0rj
         eZEPwWtLCWhUglpHALH8ApFYYcZMrcAtZXH66REz2CWvx5+eC9Y8NnV5z/1eVLjnQJgS
         iI3rxkAQ35WQcB19jYC65c7H3JxibL/HB8ExHN+i+d+05HcN2TV3tXlXWFn3YT0mWbIu
         lefOj3t6ZfEU0l4acVT1lFWcrZJ0OWsNJEl6T2hY7nWlE5rPjZ5fioJ5zx5awwk2t5AJ
         tFYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930085; x=1796534885;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        b=fBiwiwYoG2Ke2mMX07SqLmVYd/B7Hx0ktHoCzjHDr54RZIKkPmRLDX4eugkv0TqYFu
         xN17dQ+Ag8T5Wdhp+K5iUyaIQ08BhMBb423IL9U+V7F0mRLZ/Tjnk+jrD6Sbsi/zVZQ6
         A+ioLg+MDdSO3f4ipIHeJByhckOFBVLWhbQTQPD4CFr9h50VIkYUGyhOM5nRhfDXgsGP
         5K2yeS8SxpSZRwD5IqIv4pzymmd31jU3+/SiXt1/sXfQT9OhWNE8vNFX9Ho/k+mYkpm0
         HFVWWQlrKov0dA5RQFpnXS7FeMwFwrjfffihupXkzNg6rCHtyAFw9ZywaQfFZubDCvMr
         hYiw==
X-Forwarded-Encrypted: i=1; AL+hErGmv+iIOTMAkVKsltNENchUCuKn48KqNntl280NgbyHAt8J9ejnpbsMKuLL5Q4pKt4FJy/l8Jjt7Gr9XEbogVo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8W89mpwRTGtiwfdwaukhN3/XEMl0AsiGCPSGQlEmqZncAZMWQ3
	/AEMxiQek17xRRdukUyEIbT/biomVSjc1UipK043VQhNdbBgZr4rv2/yq9nvqzez6fOBIFY2P/O
	I0YgzH4PU+I/6p8DUl8b3+wWmFZ8RUDfpIK2fs9hlPg==
X-Gm-Gg: AZFdTZf0EhZYcq6rJqihclUQRbaI8FnkbWbFYB6dhqB4KsER9WFRwZqddnEEcvP5VtW
	UiyBDbxi+slwhKjIiN2Xk6S031lTYHWVn6JQeCfL9MsCDGBT6F/9pNMXF5tKCbqNGvWMK/mYrPy
	4KAZSs7t7fCw9eHAIv3ummI5QLlsafY4KxLepleZsGl+cqzuH7MiF564EZ0sqSVQg/fddIqJkCi
	yLBb7lbOkRPqiyHhzzOhBzIygEWz1CxFVosm6+P6CZXX95ZNnwem4KsEvTCpe8Up1FTerr/MsEB
	DRwrAC9sr6DtMqHqt9rU564k8UB0qoRVkVeyEELVH5tcbx/yT/CQEUjWgP6eLL+zXvUpkav9kQj
	MTUs/Fgroe7dmsZ4I3YPU705Al28xKOFwCWg1FVWZYK+UYXXjmBa0CYDluI8mYAmBaXbebOzS2J
	EhZEWHFRI8WWXnu/IANII/X8807J5DwXkJrvI3su+Ld3XM/2qlP4sPDlJZ
X-Received: by 2002:a05:6000:2906:b0:4a3:777a:a964 with SMTP id
 ffacd0b85a97d-4aba58de987mr58927214f8f.0.1795930085440; Sat, 28 Nov 2026
 21:28:05 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <OSQPR01MB63265385597FE472C4209353C2602@OSQPR01MB6326.apcprd01.prod.exchangelabs.com>
In-Reply-To: <OSQPR01MB63265385597FE472C4209353C2602@OSQPR01MB6326.apcprd01.prod.exchangelabs.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 10:57:53 +0530
X-Gm-Features: Aa3M54rW7Q9V6BD_mvxCU9PzCBB7X6o8Y197f4Rn4h1YUuvvQsbebK3q5w-UfD4
Message-ID: <CAAhSdy1XFMQDja52KKYA9VOfQ313PdMSYFBPaxjXwL_rXBT-fA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] RISC-V: KVM: Preserve resident guest Vector state
To: Andy Chiu <tchiu@tenstorrent.com>
Cc: Atish Patra <atish.patra@linux.dev>, Palmer Dabbelt <palmer@dabbelt.com>, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	Paul Walmsley <pjw@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Xiaochun Yu <yxcnew@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

On Tue, Oct 27, 2026 at 6:52=E2=80=AFPM slack up <yxcnew@outlook.com> wrote=
:
>
> From: Xiaochun Yu <yxcnew@outlook.com>
>
> kvm_arch_vcpu_put() saves the guest Vector state and restores the host
> register file. A later vCPU load on the same hart saves the host again an=
d
> requests a full guest restore, even when no host user touched the Vector
> data registers in between.
>
> This RFC keeps the guest Vector register file resident across a vCPU
> put/load pair when it is safe to do so. A matching load restores only the
> control CSRs; all uncertain cases retain the existing full-restore path.
>
> The series is intentionally conservative:
>
> - every dirty vCPU put still saves the guest state, so guest memory remai=
ns
>   authoritative for migration and userspace access;
> - a per-hart owner records an opaque vCPU identity, an allocation cookie =
and a
>   state generation, without retaining a dereferenceable vCPU pointer;
> - task Vector save/restore/discard, kernel-mode Vector use, preemptible k=
ernel
>   Vector task resume and CPU state changes invalidate a resident guest be=
fore
>   the registers can be reused;
> - reset, dirty saves and KVM_SET_ONE_REG advance the generation;
> - KVM_SET_ONE_REG advances the generation before copy_from_user(), becaus=
e a
>   partial copy can modify the destination and still return EFAULT;
> - the optimization is guarded by a read-only module parameter and default=
s to
>   disabled. The generic invalidation sites are guarded by a static key.
>
> Patch 1 establishes the generic invalidation boundary without changing KV=
M
> behavior. Patch 2 adds the owner tracking, CSR-only restore and tracepoin=
ts.
> Patch 3 adds focused lifetime, ONE_REG and partial-fault regression tests=
.
>
> This series currently depends on the separately posted build fix:
>
>   Message-ID: <OSQPR01MB6326DDE9C2F390EA3F0F444EC2662@OSQPR01MB6326.apcpr=
d01.prod.exchangelabs.com>
>   Link: https://lore.kernel.org/all/OSQPR01MB6326DDE9C2F390EA3F0F444EC266=
2@OSQPR01MB6326.apcprd01.prod.exchangelabs.com/
>
> Ze Huang <ze.huang@oss.qualcomm.com> independently tested that prerequisi=
te
> with GCC 16.2.1 and Clang 23.1.3 and supplied a Tested-by tag in this rep=
ly:
>
>   Link: https://lore.kernel.org/all/DMCBQSJ0B22A.2TDXAXPJNPZL2@oss.qualco=
mm.com/
>
> Validation on Torvalds master 21a7f44fd076:
>
> - CONFIG_RISCV_ISA_V=3Dy, CONFIG_KVM=3Dm: full Image + modules build;
> - CONFIG_RISCV_ISA_V=3Dn, CONFIG_KVM=3Dm: full Image + modules build;
> - lifetime, ONE_REG and partial-fault tests pass with the fast path disab=
led
>   and enabled;
> - nested KVM/RVV smoke passes 3/3 with the fast path enabled;
> - the smoke trace recorded 785 owner hits, 784 CSR-only restores and eigh=
t
>   conservative full fallbacks, with no trace-buffer overwrite;
> - no emergency, alert, critical or error messages were present in dmesg.
>
> Development note: OpenAI Codex was used in an extended interactive sessio=
n to
> assist with source analysis, implementation and selftest drafting, experi=
ment
> orchestration, patch review and changelog preparation. The prompts focuse=
d on
> modeling per-hart ownership as a cache-validity problem, enumerating Vect=
or
> register invalidation boundaries, reproducing partial KVM_SET_ONE_REG wri=
tes
> and reviewing the resulting patches. The build and runtime results above =
were
> collected from the stated test environment rather than inferred by the mo=
del.
>
> The nested QEMU result demonstrates functional behavior and event counts =
only;
> it is not presented as a performance result. Hardware performance measure=
ment
> remains future work.
>
> Feedback is especially welcome on whether the generic invalidation callba=
ck is
> an acceptable RISC-V Vector/KVM boundary, whether the default-off module
> parameter is useful for the first version, and whether the behavior patch
> should be split further after the interface direction is agreed.
>
> Xiaochun Yu (3):
>   riscv: vector: Add a guest owner invalidation hook
>   RISC-V: KVM: Preserve guest Vector state across vCPU put/load
>   KVM: riscv: selftests: Add Vector owner regression tests
>
>  arch/riscv/include/asm/kvm_host.h             |   4 +
>  arch/riscv/include/asm/kvm_vcpu_vector.h      |  54 +++-
>  arch/riscv/include/asm/processor.h            |   1 +
>  arch/riscv/include/asm/vector.h               |  31 +++
>  arch/riscv/kernel/kernel_mode_vector.c        |  38 +++
>  arch/riscv/kvm/trace.h                        |  98 +++++++
>  arch/riscv/kvm/vcpu.c                         |  54 +++-
>  arch/riscv/kvm/vcpu_vector.c                  | 252 +++++++++++++++++-
>  tools/testing/selftests/kvm/Makefile.kvm      |   3 +
>  .../kvm/riscv/vector_owner_fault_test.c       | 147 ++++++++++
>  .../kvm/riscv/vector_owner_lifetime_test.c    | 127 +++++++++
>  .../kvm/riscv/vector_owner_onereg_test.c      | 191 +++++++++++++
>  12 files changed, 976 insertions(+), 24 deletions(-)
>  create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_fault_=
test.c
>  create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_lifeti=
me_test.c
>  create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_onereg=
_test.c
>
>
> base-commit: 21a7f44fd0765fcc5194130b28767786eba1d1e7
> prerequisite-patch-id: 370f0468ecd4354950ab075162058e4b7c31768b
> --
> 2.43.0

We need more reviews on this one. Can you please have a look at this series=
 ?

Regards,
Anup

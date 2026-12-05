Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468164;
	b=uxouVWClenzwdcT8h32Lmm4E/YjgFFkbER2muXLZasfRBTjaJCLRqhQlePh9sRthmIDq
	 H4O3ovOofpokPhqpUSQNY0TfZzlRRBuTm/cT2NVssdl2TriCgv+PWZV8iZEWRSqKzhS13
	 eYyGFML7wCKYvvEeR7RLYp7sb5w0QZEujfcliS5u8RaFTu00Usd3sPIQ+xOPWKagDC1zT
	 o5yt7BsXMiGlRcBSSVpwq4zL0Va4aYjcEx8wEGi7w4s11Mu0XmKDXUstp/7eMk5RiwHW8
	 YzlPhegMKQmPFIVujDiWZ35LCTcZ0FXJMpsXc6T7rQDcPBQJlpQ1p8+wxC95rctPZbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
	b=sqJpV85Pca2FuPItO+Qz6vsq/T5B+Y2c2i29h52NtbVMgIVGERPs4PbUwXHnpklXboM3
	 6MlwtfW0Q8yoc9wVhN/NOVZTeb5e7xjPkL5nD+w/lKpWAXzFgxIlJNS77M70cpo+0Yngq
	 LpU53g9/0Qbt7/uwFUYMstroEDjYg+rxbiI8g2REgYqyVK3KIcPRYMuYNEQbGu+9PpTjf
	 dcengnwLdIUEcDz+uk22Vt1NViXKdqxPttGaoF2gETSqPchXru4Mbqk3fYDYewrCeFr9A
	 IHx16ptX9/U4k4q4fwFAL1ZTH8KPpqhRu89ohNFimEbI93iLu6MbHKI2av0iJo2T5zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pujTyF9+;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E93606A33F
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 10:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E93606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pujTyF9+
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso2239096eec.0
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 02:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468163; x=1797072963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
        b=pujTyF9+6z2iYzfzI7ryNiEd26GEFls7PLaHm3Mdt8gTb+VtDlYa2DlkPmBYJB7l0Y
         fuo9nVOM87IxylOz5/aSQ8G3IfL6lwP7HpZwq+LhyXbQ1eiillFw7pkLlJJ19KwRlZ1V
         9QcIzevNYEdBVMQDOaV3WkupnjP5SMwcjHPbpaEWZXNcx+dAHh9kyHv7EP2NZ9MWWIvf
         sAYoe7sFN61hrA4vzAUCcpEni1uig/ZqpkTqV95izF2aiCZBwpaAGZPuz1x/y4BduDoQ
         Y9A6Az5mT8rQXuZnvyd4ebSukf25syQaYRSb8RhSzyeAe+on+VXXa5XKzcacoL7WMfBZ
         cWaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468163; x=1797072963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
        b=EhTAj0ssqA+sAvxCA1FKvhwFkxXzlvb3CUlX4PaIqOpfNTf1L2OfS3ImSRsuR8CMA4
         +FE7hiLNQlkGxKLm6PNjfHyl/N7F0STI1gOpo9R2bo1davZ0r2nK/TicOjKU/7m+Ahw/
         nUM5bWB/+q7iODMmmuYKKTnlEuU8+Ex4dhmGSx/wwjfADISJsgIIUfiAs2nZZ9l27g6E
         tHBxn13jVgdJBnd/zL6KIKTvoPWaTzyM9ltp5C2Dl4IZUjiSoj459vngRncRNA3hnL4l
         uOI5w0nmw3AcsxfiFqsp5hFRRrursxkdguxUEMKLs07SxZ2Lct5M/npHIXWFSbQqAXeF
         HI+g==
X-Forwarded-Encrypted: i=1; AL+hErHB3rG/DwWI7UenQioVw2vGloUs+U825MQtBYy/lbUYNKN7ar2yPmSLvYsL1wat0KbdHJ1+zRYqXQbJY/RSbiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd60BuivYBjVfIwpqfmI9x7qxBlbn0fMziRAM7IoLn7B3g4zK3
	t5dKrMypMzIsq7huocY92PfL1ZizpUlXdH5ks8KMYYG/pSLdGYz7ERaW
X-Gm-Gg: AZFdTZedGd/KnIJmWvs8ZrCwgKZiaIit/gPe23lYNrZs1GnfodzLjyqIzA7sNxUiLMZ
	rZ8x6k4MvtGyN178/LDy/dn+KjEiuHVJ8HEdg+Ge9AjGOTNWlrA416iopBuucFKzUrawZJzPFGQ
	fVl/5Vt8WweT5WOh78B1NPsfGE4oRYFMim2oH+bmQkhgdPkdDeA9sN+QsriU5Iu+xIitTb6WBCO
	u9tz+UCv0HsNQDVb0WAOZo9bvugKpQx3CUhiqezCPtmifzILAiGvjNR72YVU5L9n1Ud1y+bpJ+1
	H3PXcRz+WusSTtvH7Hgnt5absfGPd1grK/g8qd5g0Q+9PgpnTJDqT1TGeYU1aH0jXtKAevd5fjm
	cLw3rM+hKqtPhPEb9LqA9dHg0DwvMNndRF8Z/0FSBUqVSzxmYx4PzvboaEPM7yZJfOQ4+JdX9NH
	JoiRJ2Qh/G0425oWELfProc6ofOPujBTqrcZsfvOm/GT4nC+/mGE8N/+8FyWgy3Mv14cbu2Jy2J
	eFkWunv5JhSLjP6pH1gKPRlx4ZQ139xjfekTmcGLzfGRiP4QZQoWEIpdzJNjBxwcOVhmbhKi9Mm
	NjlmePU1TWiSD09/gwL7BtmmmCyrP5pWW1JtG86p1+TaPgG3eEJJeoArlwdLCI+xS4Gs
X-Received: by 2002:a05:7301:f23:b0:386:d310:4c1c with SMTP id 5a478bee46e88-3875216e25dmr4900564eec.21.1796468162668;
        Sat, 05 Dec 2026 02:56:02 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:56:01 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kees Cook <kees@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Florent Revest <revest@chromium.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] exec: don't honor PT_GNU_STACK PF_X under MDWE
Date: Sat,  5 Dec 2026 10:55:46 +0000
Message-ID: <20261205105547.1251214-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
References: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With MDWE (PR_MDWE_REFUSE_EXEC_GAIN), mmap() and mprotect() refuse to
make memory writable and executable, and MDWE is inherited across
execve() by default. But a program whose PT_GNU_STACK has PF_X still
gets a writable and executable stack: setup_arg_pages() adds VM_EXEC
with mprotect_fixup(), which doesn't check map_deny_write_exec().

Under MDWE, clear VM_EXEC for EXSTACK_ENABLE_X as for EXSTACK_DISABLE_X,
and warn once. Don't fail the exec: the marking can be an accident, as
in the first example of commit 47a2ebb7f505 ("execve: warn if process
starts with executable stack"). A marked program that runs code from
its stack gets SIGSEGV instead.

Fixes: b507808ebce2 ("mm: implement memory-deny-write-execute as a prctl")
Cc: <stable+noautosel@kernel.org> # code run from the stack gets SIGSEGV under MDWE
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 fs/exec.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..d23f87301abf 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -660,12 +660,21 @@ int setup_arg_pages(struct linux_binprm *bprm,
 	/*
 	 * Adjust stack execute permissions; explicitly enable for
 	 * EXSTACK_ENABLE_X, disable for EXSTACK_DISABLE_X and leave alone
-	 * (arch default) otherwise.
+	 * (arch default) otherwise. MDWE refuses writable and executable
+	 * memory, so under MDWE treat EXSTACK_ENABLE_X as EXSTACK_DISABLE_X.
+	 * The marking can be an accident, so don't fail the exec.
 	 */
-	if (unlikely(executable_stack == EXSTACK_ENABLE_X))
-		vm_flags |= VM_EXEC;
-	else if (executable_stack == EXSTACK_DISABLE_X)
+	if (unlikely(executable_stack == EXSTACK_ENABLE_X)) {
+		if (mm_flags_test(MMF_HAS_MDWE, mm)) {
+			pr_warn_once("process '%pD4' asked for an executable stack, not granted under MDWE\n",
+				     bprm->file);
+			vm_flags &= ~VM_EXEC;
+		} else {
+			vm_flags |= VM_EXEC;
+		}
+	} else if (executable_stack == EXSTACK_DISABLE_X) {
 		vm_flags &= ~VM_EXEC;
+	}
 	vm_flags |= mm->def_flags;
 	vm_flags |= VM_STACK_INCOMPLETE_SETUP;
 
-- 
2.53.0


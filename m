Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148548;
	b=4rgP0SuD9UrnfJ5aJXdEhbwZVSt418vKRY3biRqcOlQHXq8gKuH9NIvwrg9LKRUFutUu
	 ZzL/WEc0Z4LginSEkNSSqqOaquUz1g+lLgQWdYzLiJxw+lMo0v4MFlqDOdG3a82rw+4l5
	 I5rJi5Hwri4jWVsTGypC+g35PZuDhNKkJENXNpaKZ1JmWNqCDocqFDnlNdDRtJ1nGSFT/
	 SxCOYuPTkJDF5dE0WrjbGFvbnW31GkK9mXcCe7nMJnUpdNh1ka/9OK5xWZmpRb78bXD93
	 hdIgWqbXbOFAIIF9nqPFouJOKgHbQLUo2d7EQ5tPbZtl1qFVn1voC/WE3EzyRsjW4JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r8HHbA3/2yzYO7xtp+EoNnBRbN94Oak37W3Z8+V9m9o=;
	b=iSewe3z/sQtBrEe9HAVJs9yaE0ou2EEec43DsV1p9hVKDBpNsfLrwLzMnVFdbP6Mj9KV
	 Qr2O//B5OtpUJlB/tkg0QApo2Y3rgOqnD16Kheo8JHIPL3S8ax1XuOdht1OgaGqToapv7
	 OdwY5hSf1lSTV2wV06SmPtVVJ8fgIaXh0GAn72H1bYYfcAOCNVbjjQE8ZSX6ChmcaYuIr
	 jjbHDWRbrZxNlX/MzMLQyrH12Tf8austm0uCGQvP6dTL9B0NclaTqgw/wSTyn20ad1kQL
	 qpUwcKFaB6wNjQbWQRnBG50UtO3DWXr3LsVLbqFzGFQLCpdI3b5weuJJMiXJaQ7ei3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHSnsyLa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49928606A335;
	Tue,  1 Dec 2026 18:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHSnsyLa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F62E1F00A1F;
	Tue,  1 Dec 2026 18:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148547;
	bh=r8HHbA3/2yzYO7xtp+EoNnBRbN94Oak37W3Z8+V9m9o=;
	h=From:To:Cc:Subject:Date;
	b=gHSnsyLaytMVMbhCRHhOPTGxTMAad2fhHJzncF5bmxMn430ON1rBfEBCAvO4Bsa1F
	 UonZv/t5at5rsRZqvPoPqyC9kiqTlEb/VWMyUQJLzde+jvEteHZZ8O3UTo2HRdqC2G
	 03f4caLv+enDk7Qo6W/dfLVN73Q8jztHozMeQ5ex5T7pDmmbrKEshCfd1KzPFeGsvR
	 gn+Msk1OhK3bs8NUs5bhmF/3hmNXHwBZ1XtTh7sR0OZ78YcplHr6F/Q/A+y53gxByu
	 B0G3E/y4Zfn4ApG7bgjhUVFeuRHiyUfZeUGvMy7oYciTZRX6bC3Xuu/aahs2TH3d2h
	 fwhAQ8QDPZhzA==
From: Sasha Levin <sashal@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Andy Lutomirski <luto@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>,
	llvm@lists.linux.dev
Subject: [PATCH] selftests/x86/ioperm: Fail the test when the child fails
Date: Tue,  1 Dec 2026 13:08:54 -0500
Message-ID: <20261201180855.740952-6-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

main() counts a child that died or exited with an error in nerrs, but
nothing reads nerrs, so a failed child does not fail the test. clang 23
points that out:

  ioperm.c:25:12: warning: variable 'nerrs' set but not used [-Wunused-but-set-global]

Return 1 when nerrs is set, like the other x86 selftests do.

Fixes: 0eb1d0fa6a68 ("selftests/x86: Add a basic selftest for ioperm")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/x86/ioperm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/x86/ioperm.c b/tools/testing/selftests/x86/ioperm.c
index 69d5fb7050c25..6c36e316de956 100644
--- a/tools/testing/selftests/x86/ioperm.c
+++ b/tools/testing/selftests/x86/ioperm.c
@@ -144,7 +144,7 @@ int main(void)
 	printf("\tDrop privileges\n");
 	if (setresuid(1, 1, 1) != 0) {
 		printf("[WARN]\tDropping privileges failed\n");
-		return 0;
+		return nerrs ? 1 : 0;
 	}
 
 	printf("[RUN]\tdisable 0x80\n");
@@ -160,5 +160,5 @@ int main(void)
 		return 1;
 	}
 	printf("[OK]\tit failed\n");
-	return 0;
+	return nerrs ? 1 : 0;
 }
-- 
2.53.0


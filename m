Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807473;
	b=pd0I3q/MhLn4oZrqCwO8i+PubLbD5MW9jea2lKiCzqwLronHW74HYDeW7JUeUeV/8ZaQ
	 O9xv2JwqFbw5Djeb3A+04wtvXM2T+lbhFy7LFi0YzfU+TDYUdd1m7vba1+9f0vIpgvSnT
	 138EXpR/NwSZbcIR7vlk4bxF6VIi042H+d+/eRdW1nDrNEhYLn8fWtquxowt4WfcE3fOQ
	 nVG/H0N/bZ+CeviAg11RNyUZOgyEBRrl+zaXOTYP8jHKm6OrLHuxf/yHXzJ/Bs2LQW30Q
	 Z37a7kSK+eoHPYq75HhRU5RIPKlTl0B78w6rWhJGXMO5mUES2QVRDbvpqqEFBTds3VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V7DrxJHBjM1epAwEXs1i1M3trn8sy2cVgPGw6rmqIq0=;
	b=qH+xiT4hoeMA+MwHsww6PLhxa9WNv1It6gZD1HS34fVdAI2Xjnkqdb0jb/5e4vnh2EUN
	 Dos4Qj/yVvOoIeM9DzDH6a3ORZfVMcqnpKhBmw+I6JlWFsT8OXfFg1HPNbs5M7lXEruiZ
	 ntjb5TavtEhss9O1wb+qdmvdwl0D9zZsquDtiBE5psk7O5BruaLIs7A7OdWqJIMuyaTPp
	 WgpL1YZwwgt/rOr91obUPBbI1OzvP7UDntNrN0Ty/zt6KRdVf+1I2dmT+V458BZzkU5Cy
	 FpXJC0+KpIVpN8MzlYXxFnVVl64gSyS8qeEyVDn0vikgQY6Nurg4Epb3TkYdooEGAJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/i6oKBG";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD793606A334
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 09:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD793606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/i6oKBG
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso1563788c88.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 01:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807472; x=1797412272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7DrxJHBjM1epAwEXs1i1M3trn8sy2cVgPGw6rmqIq0=;
        b=N/i6oKBGU2sy6S8NCQJ6RaY/os5fxM9WEfSdB2+DSUjG60Pe+1NUucl9TY7bqRc8Hm
         lEemNf1vrKKedlozmbZUCaeMGxJOj/SQluiwTHFdj3ZahWnAFDGV8aLYrGC3llIQzCaK
         gVqnSGyz92Vu1I1E/oRq89heNVDevVlWrrvqUwVLqyXDuFwdeh0sAbal/4xYAS81ObaS
         jzU+8+F84iC1u01i0N0pEZIV4xFGMRADyncdi0d+gOLye23BN3TgZNSWysE9VFA+GUj6
         qNAlStrsNbexE2lrUZCItWE0Us6guN0gbfXizydXVmgXfMjcRqrSlO1+UHmBQQTjcCqn
         9m3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807472; x=1797412272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V7DrxJHBjM1epAwEXs1i1M3trn8sy2cVgPGw6rmqIq0=;
        b=GawIQeUsxkVVlc0sesyd7BMitLqAQcR+mbwqNqb673lO7IWnYh7UASX7MyyQIjWH4J
         28J9I0c9kaEbc1TO/IOkBN/BeQIBUZYNvFgkGlBl78a0StbYODUFrkiJTAUBGVAcl6uv
         wFmWJfCArWZtschaORdHzMZvuMXkvGr+/p9tCKP5Q6qtclc3YuOcy121dxSc+WreqF4V
         l/6i14PepATY2KWtLbJaXNy19x8Kep1G5716j+8Bej1FmgoVcH/A+0I9kGL2fjnV53/m
         5IOMf60gkrScivRCfocojk6VRFqKkqivxDpdDdlBBM/z75U9ytT9lB6IY/0+eww7QbZV
         5Hfg==
X-Forwarded-Encrypted: i=1; AL+hErGP1ye87pGnPRPGKB8FHj3dpS0lzIxyAEqbHmOKU1abUn4QG6Ncptm3WHg6/0VdLWdlJ6rYC7Ry9ufHvKtOQxE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xtYjdN7bm332GzM2DE/GyuHg9AZ5zf63R5h2tDWjqTYy/CxuB
	usrmrkcZp3LMMWl2ot1lBKPtMY+hRnAdPhrcvEUhQ2QB52z0r1ajfSGl
X-Gm-Gg: AZFdTZelFJCboRgTI3d7Yi5kH8afuiRvWYXF4J9xfwHzv8FgNTN9J0VXzsQGHd5L+ea
	DB3YUcpDTbYyr4am0CuPoUq4PtAMdk9ZF0iHAH9bBMkNrAIAtgBHt8XDcycUuKHIcrjLwV/QtO8
	xjllCb1IkNN2WpPK1M95uPs1M53Bw7dBn5BN3CszNi6dr2Rgsy5jZgzZn9hD/ur1Rsq6dPN99dN
	3DIBgA3DJVveikbU/Scwq0fGRMRSiN9lAyUm2eqRsRFEqxwp5L9ku98AYAHgAGwhqJCUNDTj7m0
	LwT3rxWUyPGN8hr1T+qogiIbdvLREo82lNv6PNf9HgwB75HcBy/F4KuOlZMl9qGl46U06/AHBXu
	ZABirGB5/+0/dFDTPgcaf2/PA9OXgE1NQpM6hi32D1eY7K+b2cy5bd/AJz/YN+T0tofQ2LT2U1l
	4cVodH82ZFyGeNoL9LC/IqF0JAsHEAYZpkM7DduJKLwFBSXIWvIbWbn6Bjs9r8v2UuuspY58lFq
	ZHxvT5m5zVLjvhsyGyI7fKGW1cDcEOrubYcZ7O3e8sCaUG/Fosz0x2b9VVilYjoAiohv9ULz67f
	ZRhgVaoYyvXAyukV7srlKL3nJgeZu2m2isb+GHgcyw==
X-Received: by 2002:a05:7022:b1cb:20b0:1b2:48db:23dd with SMTP id a92af1059eb24-1b5fe889f57mr1800173c88.16.1796807471996;
        Wed, 09 Dec 2026 01:11:11 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm13227006eec.3.2026.12.09.01.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:11:11 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] KVM: selftests: Clean up in stats_test() when no stats are defined
Date: Wed,  9 Dec 2026 14:38:59 +0530
Message-ID: <20261209090859.205245-4-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209090859.205245-1-gokul02k@gmail.com>
References: <20261209090859.205245-1-gokul02k@gmail.com>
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

stats_test() allocates the id string before it sanity checks the header,
and returns early if the kernel reports no stats descriptors. That
return skips the cleanup at the end of the function, so the id string is
not freed and the stats fd is not closed. The callers hand stats_test()
a descriptor that nothing else closes.

Jump to the end of the function instead, to a label placed after the
frees of stats_desc and stats_data, which are not allocated yet at that
point.

The id string has leaked since the test was added, and the fd since
stats_test() took over closing it from its callers.

Fixes: 0b45d58738cd ("KVM: selftests: Add selftest for KVM statistics data binary interface")
Fixes: 87d53582bc8b ("KVM: selftests: Clean up stats fd in common stats_test() helper")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/kvm_binary_stats_test.c b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
index b7dbde9c0843..87543b95fd60 100644
--- a/tools/testing/selftests/kvm/kvm_binary_stats_test.c
+++ b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
@@ -53,7 +53,7 @@ static void stats_test(int stats_fd)
 	/* Sanity check for other fields in header */
 	if (header.num_desc == 0) {
 		ksft_print_msg("No KVM stats defined!\n");
-		return;
+		goto out;
 	}
 	/*
 	 * The descriptor and data offsets must be valid, they must not overlap
@@ -164,6 +164,7 @@ static void stats_test(int stats_fd)
 
 	free(stats_data);
 	free(stats_desc);
+out:
 	free(id);
 
 	close(stats_fd);
-- 
2.54.0



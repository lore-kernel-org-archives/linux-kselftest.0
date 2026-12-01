Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148542;
	b=LkI08tbkPsxcsNHVm2M3b8RNAhAJEAqVdH4lc/JL3Z8k5WzVIzZ+DbG6uxr3u6PyN7i5
	 n2Q8iaZyRgVU6GNn3vuTjRaFGPQgSP6Zf/4FwAtwqHUsf26NtvawGHUOttylc4YRcAqsL
	 SyvWo/yeN0CiyY2OPDRfKrshg3Is60w8Vnh3G6e2E4DJflvUYbs2vU6hc7bAZitM2xDTQ
	 +1RSZsTSDCSgrGHAgy1Pmc7J4RYhIZXq7vtd3oSkRObF33Ry7hKJ9Wvrxm+ECoDTLYaHG
	 KQ8hZIQDTueERyLwTuMMcmrmPsg6j5BCY37uIORRdfZwKH66GqkesQZFUBZwZecsHlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148542;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FvD/3bgMRLGBzCWm28alQDOhAzpbbURAme2jonrgPB0=;
	b=Z5RE8w7azJoaTS0ZDfsf0RJ1ZEzfLoPb0rbUyCW5tWB+OW0i4CDqVN+4N8qbOPTdkJ/K
	 yLxRGCp5v5EMFiBsGu2FZXCc7QOEAOGsTFFQsp8o7c5YmFayea4k7biOXHIy4UUXoHNHt
	 SO1TyHWb0TOxO0qqcEoG1LxF/sx7vfUUmMTkf/mchOvwIfxkhPxuLH1hw221efenFDd6g
	 qHzpnfWq5R++KA97hwEEkBt6AGvhbT2ZfD/EpgVcdSLyOmHzlVKCiDRl3+y4utyKHR+Lf
	 IQLUG2fybayTkWnOIWUivuG1Q18spox4vdawXS60Rel6PHoTXxWauhusPuwAx1nEfKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oU5FF5mM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91707606A329;
	Tue,  1 Dec 2026 18:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oU5FF5mM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 492FA1F00899;
	Tue,  1 Dec 2026 18:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148541;
	bh=FvD/3bgMRLGBzCWm28alQDOhAzpbbURAme2jonrgPB0=;
	h=From:To:Cc:Subject:Date;
	b=oU5FF5mMt7O0DR8oPRdVUxBHLnRo5jniGYayWHFCbqqZy7GNjSF/+yL6uipbQVrzg
	 daBobJL/PX1ctVuEe3Rp6wezJJF9LnXY3R5uL6cj4P6RKONXh8AZb4Wg7dUE/1PW9t
	 9djGBXFLfwHHdX2f8c1ULu/voc4bjjq95h06/mJJgQfSo3WQtf2SpX4X+Am8gl9qw1
	 hAxzHRbbCp0Ypo78xQYN76bx++St6fR5Owgq0opsr+Vzap48PxLn1ZqNWI1l3fUgEh
	 Ho7TVD50ZquFn95L2JW4QwdQ5HC3wh2pP1oHmPSTASpBs6UguM3cqvLOlfNbPTyKGd
	 AcrPwkWoxQKgQ==
From: Sasha Levin <sashal@kernel.org>
To: Shuah Khan <shuah@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests: lib.mk: Do not print the build steps with make -s
Date: Tue,  1 Dec 2026 13:08:51 -0500
Message-ID: <20261201180855.740952-3-sashal@kernel.org>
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

lib.mk prints a line for each program it builds, also when make runs
with -s:

  $ make -s -C tools/testing/selftests/acct
    CC       acct_syscall
    CC       taskstats_fill_stats_tgid
    CC       cgroupstats

Leave msg empty with -s, so that only warnings and errors are printed.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/lib.mk | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/lib.mk b/tools/testing/selftests/lib.mk
index 506cb26510e4d..8034da31fbc15 100644
--- a/tools/testing/selftests/lib.mk
+++ b/tools/testing/selftests/lib.mk
@@ -70,7 +70,9 @@ Q =
 msg =
 else
 Q = @
+ifeq ($(findstring s,$(firstword -$(MAKEFLAGS))),)
 msg = @printf '  %-8s%s %s%s\n' "$(1)" "$(if $(2), [$(2)])" "$(notdir $(3))" "$(if $(4), $(4))";
+endif
 MAKEFLAGS += --no-print-directory
 endif
 
-- 
2.53.0


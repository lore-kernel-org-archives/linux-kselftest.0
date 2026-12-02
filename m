Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225564;
	b=TNWH0FZUQfGquEDg/7d6aCgqxRwfOq5mpKrMI4Siar2qvuXad/LoeQprAYzEV5QHS2/D
	 6ojLHc4q04cu3OoN0FxcpTGQWNe78yPJ0YHZKz4t4K/XDGxqwFdI8Mcoh12UmU+qgPVPw
	 qIZe4sw3c2aRm7PCawwBARgtNMkTdBQ7jJJ7V7JaPlZ9wgtwRddIlnCwrlvQ05rX4xymR
	 83ZAlGemzlMeAIpcdg1jmSTEl9UAnZzZqfcxr7XkyNRTK6fQCl9l486Lub/DHF3P8RZpr
	 AAfVGm0Bpx74B6WVxeJPkv1u5jnJEOK01KlCti/WTvkHAj6ZvtTFo/IDQNR6QC/8Xig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225564;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=d9fELc2gKir4B1OMZsnWKO6YuzI0ErNhisVpLzs+RVw=;
	b=JlCAzi9+ElwdHQ2zcXjZqYVBeqWoTIPeUIrIR77Lf3GL3ztBZTLhdB+CSCcZS5/sk0pl
	 lUfBBQeJbcih5nahvz4eRThbx7wTDeundY0G1qdgk91+lnJkjBSCX6VKRv8h0Jx2byXn+
	 eJGBt14BSP5ZzkV0ywM+AfmHaEhMAEnewtUgiqWUPUF/XraG3aA9E2agXBvAehiG+AnJO
	 bBLKYCYeGv5tJ9yqu9A3DENFeYhuK6tJ7V6rXO+3AF+usAL4iKTu7lIN7LkPf3OzwWz01
	 GawLZPDbWSeWSj6VSxOqWCbsxWwJCQ2Sji/fwFNUgXd1hXi8VGDg52i/MDrmQ+iQTVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Kajr4yAC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82A4606A322
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 15:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82A4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Kajr4yAC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796225563;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=d9fELc2gKir4B1OMZsnWKO6YuzI0ErNhisVpLzs+RVw=;
	b=Kajr4yACLvvvqOpI0+RaYeb42VMaDsjER06AyMOuFZQ4qijc6/sT7iHUjAVWPWa0IhXW68
	7lHyZidCPhr1ChK0CJ0FbeGwnGm/Wg7ivapP6lqToJjG+lIHbty0okwjlUp9cH3BqTi1HZ
	hA3gIatwu89htYUWlm2Y+zuZRId8qaA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-260-dTQJPED7OR6Bu00R43Y7eQ-1; Wed,
 2 Dec 2026 15:32:38 +0000
X-MC-Unique: dTQJPED7OR6Bu00R43Y7eQ-1
X-Mimecast-MFC-AGG-ID: dTQJPED7OR6Bu00R43Y7eQ_1796225555
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1ACDA191AF0D;
	Wed,  2 Dec 2026 15:32:35 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id ADA751801438;
	Wed,  2 Dec 2026 15:32:29 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jani Nikula <jani.nikula@intel.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Ivan Vecera <ivecera@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v6 00/14] dpll: add a simulated DPLL device driver
Date: Wed,  2 Dec 2026 16:32:09 +0100
Message-ID: <20261202153223.2725780-1-poros@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

The DPLL subsystem has no in-tree driver that can run without real
hardware, so core changes and userspace tooling are hard to exercise in
CI, and the pin-on-pin and reference sync paths see almost no coverage
outside the vendors' labs. This series adds dpllsim, a simulated DPLL
device driver, together with selftests that run against it.

The driver is controlled through configfs, following gpio-sim. Writing a
clock ID into a device directory and setting "live" to 1 registers a
DPLL device with the core. Pins are directories under pins/ with their
type, frequency, direction and priority as attributes, and all of them
are registered when the device goes live. The split between creating
the configuration and going live keeps the register and unregister
paths reachable from userspace, so they can be exercised repeatedly
without reloading the module.

The patches follow the shape of the zl3073x introduction. The
driver starts with the device alone, then gains pins and the static pin
operations one at a time (state, priority, frequency, phase adjustment),
and every feature patch is followed by the selftest that covers it. The
last two patches add concurrency stress tests and reference tracker
leak tests for the lifecycle paths.

The simulation loop (lock state machine, phase and frequency
measurements, monitoring features), the topology features (MUX pin
hierarchies, reference sync, media failure injection), netdevsim
integration and device mode setting follow in two further series once
this one is in, to stay within the 15 patch limit.

The driver and the selftests were developed with an LLM coding
assistant (Claude Code) working under my direction. I chose the
configfs design, the split into one feature per patch and the test
scenarios, and I reviewed every line. The assistant wrote most of the
code and the first drafts of the changelogs, and it found and fixed
bugs by running the suite on the lab host. The series then went
through several rounds of an LLM based patch reviewer whose findings
were fixed, and through a mutation test in which deliberately broken
driver and core code was caught by the tests.

The selftests live in tools/testing/selftests/drivers/dpll and run
with "make -C tools/testing/selftests TARGETS=drivers/dpll run_tests".
The feature, stress and reference leak scripts create dpllsim devices.
The basic script, which only reads, takes the first hardware DPLL device
when there is one and creates a dpllsim device otherwise. With
DPLL_DEV_ID=<id> the basic and feature scripts run against an existing
device, so the same suite exercises real hardware, and
DPLL_DRIVER=<module name> picks the first device of that driver, dpllsim
for a simulated one. The whole suite was run through the kselftest
runner in a KVM guest with CONFIG_KASAN, CONFIG_PROVE_LOCKING and
CONFIG_DPLL_REFCNT_TRACKER enabled, and the basic and feature scripts
were run with DPLL_DRIVER=ice against the DPLL of an ice E810 host,
where the pin state and priorities of the hardware are left as they
were. All pass with no warnings in dmesg, on ice the priority test skips
on the EEC device, whose spare pin sits at the lowest priority already,
and the frequency test skips there too, the device is unlocked and its
spare pin could take the reference.

---
v6:
- address the findings of the netdev AI review of v5
- dpllsim: reword the comments on the registered flag, the live helper
  and the pins array
- selftests: record a device name only once its directory exists, dump
  the pins before the devices in the spare check, read the operational
  state in the re-checks of the state and priority tests, take the pin
  of the frequency test on a device provided by the user only when it
  ranks below the reference, check both ends of the phase adjust range
  on the created device, report a missing granularity there as a
  failure and rewrite a changed snapshot entry without sed -i
- the tags sit on patches 5, 7 and 9 only, whose content did not change
  since they were given, the other patches changed and ask for a new
  look

v5:
- address the findings of the netdev AI review of v4 and the ones of
  v3 that v4 left open
- dpllsim: document the phase adjust range, its granularity and its
  reset, that a pin state set over netlink is not kept across a live
  transition either and the errors of a live write for the clock ID;
  the Kconfig help no longer promises pin topologies
- selftests: skip when dpllsim is built in, check before every test
  that the pin is still spare and do not let a second signal cut the
  teardown short, in the stress workers neither
- selftests: take a pin only when every device it is registered on
  shows which input it uses or reports unlocked, and leave the NCO
  input, which iproute2 prints as a pin of unknown type so far, and
  both pins of a connected reference sync pair alone
- selftests: leave manual mode out of the state test until the
  simulator can change its mode, and run the deferred restores only
  when the test ends early
- selftests: raise the priority of the test pin only when the
  selection does not consider it, so that it cannot take over from the
  reference, and try no priority above 255, which ice truncates to 8
  bits
- selftests: offer a disconnected pin to the selection of a device
  provided by the user only when it ranks below the reference on every
  device it is registered on, and step the phase adjust and the
  frequency by small amounts instead of going to the ends of the range
- selftests: write the current phase adjust back before the test, like
  the priority and the frequency
- selftests: fail when a device does not report its mode or a pin its
  state, both are mandatory
- selftests: do not hand a stress worker a clock-id range in which a
  leftover device sits, and fail the test when the devices of a worker
  cannot be removed
- selftests: report live objects without a tracked reference as leaks,
  move the ref_tracker probe test to the library, drop the final check
  of dpll_reftrack.sh, which repeated the one before it, and skip the
  leak check when a device was left behind
- selftests: keep the standard pin layout and the removal of what the
  ref_tracker probe leaves behind in the library, name the reason of a
  refused restore and skip a state flood of no changes
- MAINTAINERS: list the selftests under the DPLL subsystem as well
- dpllsim: say in the documentation that a failed live write does not
  name the pin
- selftests: the basic test goes without the lock for a run against a
  given device, a failed pin dump of the stress tests is one failure
  and a too narrow phase adjust range fails on the created device
- dpllsim: drop the initial reference of the pins group with the device
- selftests: make the run directory private, skip a stress test whose
  count is not a positive number and keep the deferred state restore
  armed when a restore is refused
- selftests: pass over the clock-ids of devices left behind by an
  earlier run, require mountpoint and fail a leak check whose tracker
  dir is gone
- selftests: skip on a failed device dump only when the kernel has no
  DPLL netlink family, and look a device the user named up in the dump
- selftests: report a value that cannot be read back as such, pass over
  clock-ids other simulated devices hold and return the status of a
  failed restore
- selftests: run the cleanup from the INT and TERM handlers, a signal
  that came while a script exited ended the exit trap before it, and
  track a device that fails half way and cannot be removed
- selftests: skip the state test when the selection took the pin since
  the spare check, and take a device that was there before the run for
  none of the run in the cleanup and in the leak check of the stress
  script
- dpllsim: say on deploy and undeploy that the callers hold the
  subsystem mutex
- selftests: fail the run when a deferred restore fails, a refused
  restore could leave a pin changed behind a skip
- dpllsim: say why the lock status error is NONE and split the
  documentation sentence on values set over netlink
- selftests: say why a failed exec redirection in the lock and the
  waits of the deploy cycle are safe
- selftests: skip the deferred restore of the priority, frequency and
  phase adjust tests once they restored the pin themselves
- selftests: run a deferred restore only while the pin is changed, take
  a refused restore of the priority, frequency and phase adjust tests
  like the state test does, and give the clock-id check a public name
- selftests: count the tuned pin as changed from before the set, so
  that a signal during the set restores it too, and track the device of
  the deploy cycle that fails half way
- selftests: say why the prereq check passes on a kernel without DPLL
  and why the priority test tries 1 and 7
- selftests: skip the priority test when the selection took the pin
  since the spare check, as the state test does, and move the range of
  a stress worker past every taken one
- correct comments and changelogs that did not match the code or the
  iproute2 dpll tool
- drop the tags of patches 6 and 8, whose tests were reworked, the
  other patches keep theirs

v4:
- address the findings of the netdev AI review of v3
- dpllsim: keep the priority and the frequency set over netlink apart
  from the configured values, so that every live transition starts from
  what configfs holds and the attributes keep showing it
- dpllsim: document the pin limit, the frequencies per pin type, the
  errors of the live write and what happens to values set over netlink;
  correct the comments on what the subsystem mutex covers
- selftests: tell a failed device or pin dump from a system without
  devices or pins, and fail instead of skipping when the simulated
  device cannot be created
- selftests: pick the spare input pin by all its parent devices, bail
  out before touching a pin whose current priority, frequency or phase
  adjust could not be written back, restore the reference after the
  test pin in manual mode, do not let a refusal hide an earlier failure
- selftests: signal only workers that are still children of the script,
  never delete a device named by the environment or one that existed
  before, record the mounts before mounting
- selftests: keep the files of freed objects out of the reference
  tracker snapshot, fail when the tracker is built in but records
  nothing, skip the final leak check when a device was left behind
- selftests: log deferred restores that fail, tell failed pin queries
  from missing attributes in the remaining places, fail a stress worker
  that a signal interrupted, enable CONFIG_IKCONFIG_PROC for the
  tracker probe
- drop the claim that configfs implies no stable ABI
- add the Reviewed-by given to patches 2, 5, 6 and 14 of v3 (Ivan
  Vecera) and keep the other tags, except on patches 7 and 9, where
  the behaviour of the driver changed and which ask for a new look

v3:
- move the selftests from tools/testing/selftests/drivers/net/dpll to
  tools/testing/selftests/drivers/dpll, with the shared library as a
  TEST_FILES entry of that directory, so that the tests sit where the
  drivers do
- let dpllsim refuse pin states that are not valid in the device mode:
  connected is refused in automatic mode, which the simulator runs in,
  as Documentation/driver-api/dpll.rst allows it there only for pins
  with the connected override capability (Ivan Vecera)
- make the pin state test follow the mode of the device under test and
  check on the simulator that connected is refused in automatic mode;
  cycle the stress tests through the states of automatic mode only
- add DPLL_DRIVER to pick the device of a given driver, or the simulator
  with DPLL_DRIVER=dpllsim, on a system that has hardware DPLL devices
- describe what the leak check waits for instead of a concurrent dump
  holding references, which nothing does (Ivan Vecera)
- carry the Reviewed-by and the set Acked-by of v2 over to the patches
  whose code did not change or only moved; patches 2, 5 and 6 changed
  and ask for a new look

v2:
- sort tools/testing/selftests/drivers/net/dpll/config alphabetically
  and make the scripts clean under the shellcheck run of the netdev CI
  (quoted exit and return values, shellcheck directives for the globals
  shared between the library and the scripts and for the optional
  argument of dpllsim_setup_standard_device())

v5: https://lore.kernel.org/all/20261125090522.3777494-1-poros@redhat.com/
v4: https://lore.kernel.org/all/20261112130359.840795-1-poros@redhat.com/
v3: https://lore.kernel.org/all/20261109093523.931201-1-poros@redhat.com/
v2: https://lore.kernel.org/all/20261105151852.1844305-1-poros@redhat.com/
v1: https://lore.kernel.org/all/20261103093910.596225-1-poros@redhat.com/
---

Petr Oros (14):
  dpll: dpllsim: Add simulated DPLL device driver
  selftests: dpll: add test library and device lifecycle tests
  dpll: dpllsim: Add configurable pins
  selftests: dpll: add pin enumeration and property tests
  dpll: dpllsim: Add support to set input pin state
  selftests: dpll: add pin state tests
  dpll: dpllsim: Add support to get/set priority on input pins
  selftests: dpll: add pin priority test
  dpll: dpllsim: Add support to set frequency on pins
  selftests: dpll: add pin frequency test
  dpll: dpllsim: Add support to adjust phase
  selftests: dpll: add pin phase adjust test
  selftests: dpll: add concurrency stress tests
  selftests: dpll: add reference leak tests

 Documentation/driver-api/dpllsim.rst          |  107 ++
 Documentation/driver-api/index.rst            |    1 +
 MAINTAINERS                                   |    9 +
 drivers/dpll/Kconfig                          |    1 +
 drivers/dpll/Makefile                         |    1 +
 drivers/dpll/dpllsim/Kconfig                  |   16 +
 drivers/dpll/dpllsim/Makefile                 |    4 +
 drivers/dpll/dpllsim/core.c                   |  488 +++++++
 drivers/dpll/dpllsim/dpll.c                   |  507 +++++++
 drivers/dpll/dpllsim/dpllsim.h                |  107 ++
 tools/testing/selftests/Makefile              |    1 +
 tools/testing/selftests/drivers/dpll/Makefile |   17 +
 tools/testing/selftests/drivers/dpll/config   |    8 +
 .../selftests/drivers/dpll/dpll_basic.sh      |  256 ++++
 .../selftests/drivers/dpll/dpll_features.sh   |  978 +++++++++++++
 .../selftests/drivers/dpll/dpll_lib.sh        | 1231 +++++++++++++++++
 .../selftests/drivers/dpll/dpll_reftrack.sh   |  111 ++
 .../selftests/drivers/dpll/dpll_stress.sh     |  640 +++++++++
 tools/testing/selftests/drivers/dpll/settings |    1 +
 19 files changed, 4484 insertions(+)
 create mode 100644 Documentation/driver-api/dpllsim.rst
 create mode 100644 drivers/dpll/dpllsim/Kconfig
 create mode 100644 drivers/dpll/dpllsim/Makefile
 create mode 100644 drivers/dpll/dpllsim/core.c
 create mode 100644 drivers/dpll/dpllsim/dpll.c
 create mode 100644 drivers/dpll/dpllsim/dpllsim.h
 create mode 100644 tools/testing/selftests/drivers/dpll/Makefile
 create mode 100644 tools/testing/selftests/drivers/dpll/config
 create mode 100755 tools/testing/selftests/drivers/dpll/dpll_basic.sh
 create mode 100755 tools/testing/selftests/drivers/dpll/dpll_features.sh
 create mode 100644 tools/testing/selftests/drivers/dpll/dpll_lib.sh
 create mode 100755 tools/testing/selftests/drivers/dpll/dpll_reftrack.sh
 create mode 100755 tools/testing/selftests/drivers/dpll/dpll_stress.sh
 create mode 100644 tools/testing/selftests/drivers/dpll/settings

-- 
2.56.1

